# Итоговый проект Java Pro

[Постановка задачи](ASSIGNMENT.md).

Для сборки нужен JDK 25. Gradle запускается через wrapper.

```bash
./gradlew build       # сборка и тесты
./gradlew run         # запуск приложения
./gradlew installDist # дистрибутив в build/install/javapro-bighw
```

В `src/main/java/textlab/Main.java` находится пустая точка входа, в `src/test/java` — заготовка для тестов.
В сборке подключены JDBC-драйвер PostgreSQL, HikariCP, Hibernate и JUnit.

Dockerfile, Compose и шаблон окружения для PostgreSQL находятся в корне репозитория.
Перед запуском БД скопируйте `.env.example` в `.env` и задайте локальный пароль.

```bash
docker compose up -d --build --wait
```
