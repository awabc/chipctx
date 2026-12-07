import os, tempfile


def publish_file(path, write):
    """Create `path` atomically: `write(f)` fills a private temporary file in the same folder, which
    then replaces `path` in one step. Shared caches (content-named patch copies, extended recordings)
    are written by several processes at once; a reader must never see a half-written file."""
    d = os.path.dirname(path) or "."
    os.makedirs(d, exist_ok=True)
    fd, tmp = tempfile.mkstemp(dir=d, prefix=os.path.basename(path) + ".", suffix=".tmp")
    try:
        with os.fdopen(fd, "wb") as f:
            write(f)
        os.replace(tmp, path)
    except BaseException:
        try:
            os.unlink(tmp)
        except OSError:
            pass
        raise
    return path
