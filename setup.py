"""Builds the optional native replay core (chipctx._native). Without a C++17 compiler, chipctx still
works: everything falls back to the Python engine (same answers, slower). Metadata lives in pyproject.toml.
  pip install -e .                     (or: python3 setup.py build_ext --inplace)"""
import sys
from setuptools import setup
from setuptools.command.build_ext import build_ext

ext_modules = []
try:
    from pybind11.setup_helpers import Pybind11Extension
    args = ["-O2"] if sys.platform != "win32" else ["/O2"]
    ext_modules = [Pybind11Extension("chipctx._native",
                                     ["native/module.cc", "native/engine.cc", "native/wave.cc"],
                                     include_dirs=["native"], cxx_std=17, extra_compile_args=args)]
except ImportError:
    print("pybind11 not found: building without the native replay core", file=sys.stderr)


class OptionalBuildExt(build_ext):
    """a failed native build is a warning, not an install failure"""
    def run(self):
        try:
            super().run()
        except Exception as ex:
            print(f"native replay core not built ({ex}): using the Python engine", file=sys.stderr)

    def build_extension(self, ext):
        try:
            super().build_extension(ext)
        except Exception as ex:
            print(f"native replay core not built ({ex}): using the Python engine", file=sys.stderr)


setup(ext_modules=ext_modules, cmdclass={"build_ext": OptionalBuildExt})
