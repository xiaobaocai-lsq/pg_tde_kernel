# pg_tde_kernel

Modified PostgreSQL 16.8 kernel with `smgr_register()` API, enabling [pg_tde_open_src_pg](https://github.com/xiaobaocai-lsq/pg_tde_open_src_pg) transparent data encryption.

## Changes

| File | Change |
|------|--------|
| `src/include/storage/smgr.h` | Added `smgr_register()` declaration |
| `src/backend/storage/smgr/smgr.c` | Removed `static` from `smgrsw[]` and `NSmgr`; added `smgr_register()` |

## Quick Start

```bash
# Download PG 16.8
wget https://ftp.postgresql.org/pub/source/v16.8/postgresql-16.8.tar.bz2
tar xjf postgresql-16.8.tar.bz2
cd postgresql-16.8

# Apply patches
curl -sL https://github.com/xiaobaocai-lsq/pg_tde_kernel/raw/main/patches/0001-add-smgr_register-to-smgr.h.patch | patch -p1
curl -sL https://github.com/xiaobaocai-lsq/pg_tde_kernel/raw/main/patches/0002-add-smgr_register-to-smgr.c.patch | patch -p1

# Build
./configure --prefix=/opt/pg16-tde
make -j$(nproc) && make install

# Build pg_tde
cd ../pg_tde_open_src_pg
make -f Makefile.open_src_pg PG_CONFIG=/opt/pg16-tde/bin/pg_config install

# Test
initdb -D /tmp/pgtest
echo "shared_preload_libraries = 'pg_tde'" >> /tmp/pgtest/postgresql.conf
pg_ctl -D /tmp/pgtest -l /tmp/pgtest.log start
psql -c "CREATE EXTENSION pg_tde;"
psql -c "CREATE TABLE t (id int) WITH (tde_encrypt = on);"
psql -c "INSERT INTO t VALUES (42);"
psql -c "SELECT * FROM t;"
```

## License: PostgreSQL License
