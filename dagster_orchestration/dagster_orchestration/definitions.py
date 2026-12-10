from pathlib import Path
from dagster import Definitions
from dagster_dbt import DbtCliResource

from .assets import senpai_dbt_1_dbt_assets
from .project import senpai_dbt_1_project
from .schedules import schedules

dbt_resource = DbtCliResource(
    project_dir=Path(r"E:\BAL-Data Engineer\dbt_workspace\senpai_dbt_1"),
    profiles_dir=Path.home() / ".dbt",
)

defs = Definitions(
    assets=[senpai_dbt_1_dbt_assets],
    schedules=schedules,
    resources={
        "dbt": dbt_resource,
    },
)