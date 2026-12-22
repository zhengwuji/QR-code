#!/usr/bin/env python3
"""Portable builder for qrfix (Java 8 -> D8 minApi 24 -> smali_classes5).

Environment variables (optional):
  JAVA_HOME     Path to JDK 17/21 (defaults to PATH java/javac)
  ANDROID_HOME  Path to Android SDK (requires platforms/android-34 and build-tools/36.0.0)
  APKTOOL_JAR   Path to apktool 2.10.0 jar (defaults to tools-bin/apktool.jar)
"""
import os
import shutil
import subprocess
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
QRFIX_ROOT = os.path.join(REPO_ROOT, "qrfix_src")
SRC_DIR = os.path.join(QRFIX_ROOT, "src")
OUT_CLASSES = os.path.join(QRFIX_ROOT, "out_classes")
OUT_DEX = os.path.join(QRFIX_ROOT, "out_dex")
OUT_SMALI = os.path.join(QRFIX_ROOT, "out_smali")
DEX2SMALI_JAVA = os.path.join(QRFIX_ROOT, "Dex2Smali.java")
APP_SMALI5 = os.path.join(REPO_ROOT, "app", "smali_classes5")

JAVA_HOME = os.environ.get("JAVA_HOME", "")
JAVAC = os.path.join(JAVA_HOME, "bin", "javac") if JAVA_HOME else "javac"
JAVA = os.path.join(JAVA_HOME, "bin", "java") if JAVA_HOME else "java"
ANDROID_HOME = os.environ.get("ANDROID_HOME") or os.environ.get("ANDROID_SDK_ROOT") or ""
ANDROID_JAR = os.path.join(ANDROID_HOME, "platforms", "android-34", "android.jar")
D8_JAR = os.path.join(ANDROID_HOME, "build-tools", "36.0.0", "lib", "d8.jar")
APKTOOL_JAR = os.environ.get("APKTOOL_JAR") or os.path.join(REPO_ROOT, "tools-bin", "apktool.jar")


def run(cmd, label):
    res = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    if res.returncode != 0:
        print(f"[FAIL] {label} (rc={res.returncode})\n{res.stdout[-2000:]}\n{res.stderr[-2000:]}")
        sys.exit(res.returncode)
    print(f"[OK] {label}")


def main():
    sync = "--sync" in sys.argv
    for p, desc in [(ANDROID_JAR, "ANDROID_HOME/platforms/android-34/android.jar"), (D8_JAR, "ANDROID_HOME/build-tools/36.0.0/lib/d8.jar"), (APKTOOL_JAR, "APKTOOL_JAR")]:
        if not os.path.exists(p):
            print(f"[FAIL] Missing {desc}: {p}")
            sys.exit(1)

    java_files = [
        os.path.join(base, f)
        for base, _, files in os.walk(SRC_DIR)
        for f in sorted(files)
        if f.endswith(".java")
    ]
    for d in (OUT_CLASSES, OUT_DEX, OUT_SMALI):
        if os.path.exists(d):
            shutil.rmtree(d)
        os.makedirs(d, exist_ok=True)

    run([JAVAC, "--release", "8", "-encoding", "UTF-8", "-Xlint:-options", "-cp", ANDROID_JAR, "-d", OUT_CLASSES] + java_files, f"javac ({len(java_files)} files)")
    class_files = [
        os.path.join(base, f)
        for base, _, files in os.walk(OUT_CLASSES)
        for f in sorted(files)
        if f.endswith(".class")
    ]
    run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "24", "--lib", ANDROID_JAR, "--output", OUT_DEX] + class_files, f"d8 ({len(class_files)} classes)")
    dex_path = os.path.join(OUT_DEX, "classes.dex")
    run([JAVAC, "-cp", APKTOOL_JAR, "-d", QRFIX_ROOT, DEX2SMALI_JAVA], "compile Dex2Smali")
    run([JAVA, "-cp", f"{QRFIX_ROOT}{os.pathsep}{APKTOOL_JAR}", "Dex2Smali", dex_path, OUT_SMALI], "Dex2Smali")

    if sync:
        if os.path.exists(APP_SMALI5):
            shutil.rmtree(APP_SMALI5)
        shutil.copytree(OUT_SMALI, APP_SMALI5)
        print(f"[OK] Synced smali -> {APP_SMALI5}")


if __name__ == "__main__":
    main()
