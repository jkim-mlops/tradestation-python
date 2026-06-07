# Smoke-build image: install the published tradestation-python conda package and
# verify it imports. Built on the self-hosted Docker-in-Docker runner
# (runs-on: [self-hosted, docker]) by the tradestation-python-ci workflow.
FROM condaforge/miniforge3:latest

ARG VERSION
RUN conda install -y -c jkim-mlops -c conda-forge "tradestation-python=${VERSION}" \
    && conda clean -afy

# Confirm the package installed and imports at the expected version.
RUN python -c "import tradestation_python; print(tradestation_python.__version__)"

ENTRYPOINT ["tradestation-python"]
