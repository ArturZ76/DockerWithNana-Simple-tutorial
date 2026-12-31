# specify lib
FROM node:26-alpine 

#inside the container copy this file/directory (create /app/ if not exists)
COPY package.json /app/ 
COPY src /app/

#stes this path as default directory - go there before npm install
WORKDIR /app

# install alllibs to docker container
RUN npm install

#start server
CMD [ "node", "server.js" ]
