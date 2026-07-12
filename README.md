\# Amazon WAR \& Spring Boot JAR Deployment using Docker



\## 📌 Project Overview



This project demonstrates how to containerize and deploy both a Java Web Application (WAR) and a Spring Boot Application (JAR) using Docker. It also includes Docker Compose to manage multiple containers and a shell script to automate deployment.



\---



&#x20;🏗️ Project Architecture



```

&#x20;                  +------------------+

&#x20;                  | Docker Compose   |

&#x20;                  +--------+---------+

&#x20;                           |

&#x20;           +---------------+----------------+

&#x20;           |                                |

&#x20;    +------+-------+                 +------+-------+

&#x20;    | Amazon WAR   |                 | Spring Boot  |

&#x20;    | Ubuntu       |                 | Java JDK     |

&#x20;    | Java 11      |                 | Executable   |

&#x20;    | Tomcat 9     |                 | JAR          |

&#x20;    +------+-------+                 +------+-------+

&#x20;           |                                |

&#x20;     Amazon.war                     devops-demo.jar

```



\---



📂 Project Structure



```

Amazon/

│── docker-compose.yml

│── deploy.sh

│── README.md

│

├── amazon/

│   ├── Dockerfile

│   └── Amazon.war

│

└── jar-app/

&#x20;   ├── Dockerfile

&#x20;   └── devops-demo-0.3.0.jar

```



\---



🚀 Technologies Used



\- Docker

\- Docker Compose

\- Ubuntu

\- Java 11

\- Java 8 (Spring Boot application)

\- Apache Tomcat 9

\- Maven

\- Shell Script



\---



📋 Task 1



Deploy Amazon.war using Docker.



\### Steps



\- Build WAR using Maven

\- Create Dockerfile

\- Install Java 11

\- Download Tomcat 9

\- Copy WAR into Tomcat

\- Build Docker Image

\- Run Docker Container



\---



📋 Task 2



Deploy Spring Boot JAR using Docker.



\### Steps



\- Create Dockerfile

\- Copy executable JAR

\- Build Docker Image

\- Run Container



\---



&#x20;🐳 Docker Commands



\### Build WAR Image



```bash

docker build -t amazon-war ./amazon

```



\### Run WAR Container



```bash

docker run -d -p 8080:8080 amazon-war

```



\### Build JAR Image



```bash

docker build -t jar-app ./jar-app

```



\### Run JAR Container



```bash

docker run -d -p 8081:8080 jar-app

```



\---



🧩 Docker Compose



docker compose up -d



\---



📸 Output



\- Amazon WAR Application → http://localhost:8080/Amazon

\- Spring Boot Application → http://localhost:8081



\---



👨‍💻 Author



\*\*Sanju G M\*\*

