from superset import db
from superset.models.core import Database


def enable_dml(database_name: str = "StarRocks-analytics") -> None:
    sr = db.session.query(Database).filter_by(database_name=database_name).one_or_none()
    if sr and not getattr(sr, "allow_dml", False):
        sr.allow_dml = True
        db.session.commit()

