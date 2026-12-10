from pathlib import Path

from dagster_dbt import DbtProject

senpai_dbt_1_project = DbtProject(
    project_dir=Path(__file__).joinpath("..", "..", "..", "senpai_dbt_1").resolve(),
    packaged_project_dir=Path(__file__).joinpath("..", "..", "dbt-project").resolve(),
    profiles_dir=Path.home() / ".dbt",
)
senpai_dbt_1_project.prepare_if_dev()