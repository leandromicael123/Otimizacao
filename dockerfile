FROM jupyter/datascience-notebook:latest

RUN pip install --no-cache-dir \
    pandas \
    pulp \
    numpy \
    scikit-learn

WORKDIR /workspace

EXPOSE 8888

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--allow-root", "--no-browser"]