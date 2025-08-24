# Eureka Server

这是一个简单的Spring Cloud Eureka Server项目，用于服务注册与发现。

## 功能特性

- 服务注册中心
- 服务发现
- 健康检查
- 负载均衡支持

## 技术栈

- Spring Boot 2.7.18
- Spring Cloud 2021.0.8
- Netflix Eureka Server
- Java 17+ (推荐使用Java 17或更高版本)

## 快速开始

### 1. 启动服务

```bash
# 使用Maven启动
mvn spring-boot:run

# 或者使用智能启动脚本（推荐，自动处理端口冲突）
smart-start.bat

# 或者使用普通启动脚本（Windows）
start.bat

# 或者打包后运行
mvn clean package
java -jar target/eureka-server-0.0.1-SNAPSHOT.jar
```

### 2. 访问控制台

启动成功后，访问以下地址查看Eureka控制台：

- 控制台地址：http://localhost:8761
- 用户名：无
- 密码：无

### 3. 注册服务

其他微服务可以通过以下配置注册到Eureka Server：

```yaml
spring:
  application:
    name: your-service-name
  cloud:
    discovery:
      enabled: true

eureka:
  client:
    service-url:
      defaultZone: http://localhost:8761/eureka/
  instance:
    prefer-ip-address: true
```

## 配置说明

### 主要配置项

- `server.port=8761`：Eureka Server端口
- `eureka.client.register-with-eureka=false`：不向自己注册
- `eureka.client.fetch-registry=false`：不从自己获取注册信息
- `eureka.server.enable-self-preservation=false`：关闭自我保护模式（开发环境）

### 生产环境配置

在生产环境中，建议：

1. 启用自我保护模式
2. 配置集群模式
3. 设置适当的心跳间隔
4. 配置安全认证

## 项目结构

```
src/
├── main/
│   ├── java/
│   │   └── com/topview/eurekaserver/
│   │       └── EurekaServerApplication.java
│   └── resources/
│       └── application.properties
└── test/
    └── java/
        └── com/topview/eurekaserver/
            └── EurekaServerApplicationTests.java
```

## 注意事项

1. 确保端口8761未被占用
2. 开发环境已关闭自我保护模式，服务下线会立即从注册表中移除
3. 生产环境建议配置多个Eureka Server实例形成集群
4. 确保使用Java 17或更高版本，避免兼容性问题
5. 如果遇到"Timer already cancelled"错误，请检查Java版本兼容性

## 故障排除

### 常见问题

1. **端口被占用**：
   ```bash
   # 停止所有Java进程
   taskkill /f /im java.exe
   
   # 检查端口占用
   netstat -ano | findstr :8761
   ```

2. **"Timer already cancelled"错误**：
   - 确保使用Java 17或更高版本
   - 清理并重新编译项目：`mvn clean compile`
   - 检查配置文件中的兼容性设置

3. **服务无法启动**：
   - 检查Java版本：`java --version`
   - 确保Maven正确安装：`mvn --version`
   - 查看详细错误日志

### 测试脚本

- `smart-start.bat` - 智能启动脚本（推荐，自动处理端口冲突）
- `start.bat` - 普通启动脚本
- `check-eureka.bat` - 检查服务状态
- `test-eureka.bat` - 完整测试脚本
