UPDATE GL_SYSMOD set VERSION = '${version.version}', PATCH = NULL, VDATE = CURRENT_TIMESTAMP, PDATE = NULL
    WHERE NAME = '${version.module}';
