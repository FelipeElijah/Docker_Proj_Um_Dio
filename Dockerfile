# Use the latest official Ubuntu image
FROM ubuntu:24.04

# Update the package list and install git
# The -y flag automatically confirms the installation
RUN apt-get update && apt-get install -y \
	apache2 \
	git \
	&& apt-get clean

#apache starting
EXPOSE 80

CMD ["apache2ctl","-D","FOREGROUND"]

