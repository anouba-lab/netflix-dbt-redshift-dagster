from dagster import AssetExecutionContext
from dagster_dbt import DbtCliResource, dbt_assets

from .project import senpai_dbt_1_project


@dbt_assets(manifest=senpai_dbt_1_project.manifest_path)
def senpai_dbt_1_dbt_assets(context: AssetExecutionContext, dbt: DbtCliResource):
    yield from dbt.cli(["build"], context=context).stream()
    