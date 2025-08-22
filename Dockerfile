FROM ansyslic-base:latest

RUN echo ansyslic > /etc/hostname

RUN apt install -y iproute2

RUN groupadd -r ansyslic
RUN useradd -r -g ansyslic ansyslic

RUN mkdir -p /tmp/ansyslic_install
COPY ./ANSYSLICMAN_2025R2_LINX64.tgz /tmp/ansyslic_install

WORKDIR /tmp/ansyslic_install
RUN tar --no-same-owner --owner=`whoami` -xzf ANSYSLICMAN_2025R2_LINX64.tgz

RUN chmod +x INSTALL

RUN ./INSTALL -silent -LM

RUN rm -rf /tmp/ansyslic_install

RUN mkdir /licenses
RUN mkdir /logs
RUN mkdir /usr/tmp

COPY ./license.lic /licenses

ENV ANSYS_DIR=/ansys_inc
#ENV ANSYSLIC_DIR=/ansys_inc/shared_files/licensing/
#ENV ANSYSLIC_SYSDIR=linx64

WORKDIR /ansys_inc/shared_files/licensing/

USER ansyslic

RUN ip l

EXPOSE 1055/tcp

ENTRYPOINT ./linx64/update/lmgrd -l /logs/debug_log -c /licenses -z
