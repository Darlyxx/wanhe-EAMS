# EAMS 学校教务管理系统

EAMS 是一个面向高中教务场景的管理系统，使用 FastAPI、MySQL 和原生 HTML/CSS/JavaScript 开发。项目提供学生、教师、班级、课程、选课、成绩、认证和统计等功能，并通过统一的 REST API 与前端页面交互。

## 主要功能

- 学生注册与登录
- 学生信息增删改查、分页和关键字查询
- 学生分班与教师分配
- 教师信息增删改查
- 班级信息增删改查
- 课程信息增删改查
- 课程学分与所属年级管理
- 按学生年级展示可选课程
- 学生选课、退课和重复选课校验
- 查询学生已选课程及成绩
- 查询课程的选课学生及选课人数
- 录入和修改学生课程成绩
- 班级人数及学生性别比例统计

## 技术栈

- 后端：Python、FastAPI、Uvicorn
- 数据校验：Pydantic
- 数据库：MySQL、PyMySQL
- 前端：HTML、CSS、JavaScript、ECharts
- 接口文档：Swagger UI

## 项目结构

```text
eams/
├── com/wanhe/
│   ├── auth/          # 注册与登录
│   ├── classes/       # 班级模块
│   ├── common/        # 配置、数据库、日志、统一响应与异常处理
│   ├── course/        # 课程、选课与成绩模块
│   ├── stats/         # 统计模块
│   ├── student/       # 学生模块
│   └── teacher/       # 教师模块
├── docs/              # 项目设计、接口、测试和部署文档
├── static/            # 前端页面、样式和脚本
├── init.sql           # 数据库初始化脚本
├── main.py            # FastAPI 程序入口
├── requirements.txt   # Python 依赖
└── Dockerfile         # Docker 构建文件
```

## 环境要求

- Python 3.11 或更高版本
- MySQL 8.0 或兼容版本
- Windows PowerShell 或其他终端

## 本地运行

### 1. 下载项目

```powershell
git clone https://github.com/Darlyxx/wanhe-EAMS.git
cd wanhe-EAMS
```

### 2. 创建虚拟环境

```powershell
python -m venv .venv-win
```

无需激活虚拟环境，可以直接使用其中的 Python：

```powershell
.\.venv-win\Scripts\python.exe -m pip install --upgrade pip
.\.venv-win\Scripts\python.exe -m pip install -r requirements.txt
```

### 3. 配置数据库

在项目根目录创建 `.env`：

```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=school_db
```

`.env` 已被 `.gitignore` 排除，请勿将真实数据库密码提交到 GitHub。

### 4. 初始化数据库

登录 MySQL：

```powershell
mysql -u root -p
```

进入 MySQL 后执行：

```sql
SOURCE E:/你的项目路径/wanhe-EAMS/init.sql;
```

`init.sql` 会创建 `school_db` 数据库、相关数据表和示例数据。

### 5. 启动项目

```powershell
.\.venv-win\Scripts\python.exe -m uvicorn main:app --reload
```

启动后访问：

- 登录页面：<http://127.0.0.1:8000/>
- 管理后台：<http://127.0.0.1:8000/static/dashboard.html>
- Swagger 接口文档：<http://127.0.0.1:8000/docs>
- OpenAPI 数据：<http://127.0.0.1:8000/openapi.json>

## 课程与选课模块

课程同时保留学分 `credit` 和所属年级 `grade`。年级可选值为：

- 高一
- 高二
- 高三

学生只能选择与自己年级相同的课程，并且不能重复选择同一门课程。

主要接口：

| 方法 | 路径 | 功能 |
| --- | --- | --- |
| GET | `/courses/all` | 查询课程及选课人数 |
| GET | `/courses/one/{course_id}` | 查询单个课程 |
| POST | `/courses/add` | 新增课程 |
| PUT | `/courses/update/{course_id}` | 修改课程 |
| DELETE | `/courses/del/{course_id}` | 删除课程 |
| GET | `/courses/student/{student_id}` | 查询学生已选课程及成绩 |
| GET | `/courses/available/{student_id}` | 查询学生可选的本年级课程 |
| GET | `/courses/{course_id}/students` | 查询课程的选课学生及成绩 |
| POST | `/courses/select/{student_id}` | 学生选课 |
| DELETE | `/courses/unselect/{student_id}` | 学生退课 |
| PUT | `/courses/score/{student_id}` | 录入或修改成绩 |

## 接口响应格式

成功响应统一为：

```json
{
  "code": 0,
  "msg": "成功",
  "data": {}
}
```

接口参数不符合要求时返回参数校验错误；学生、教师、课程等数据不存在时返回对应的错误信息。

## 接口测试

项目启动后，可以使用以下工具进行测试：

- 浏览器中的 Swagger UI：<http://127.0.0.1:8000/docs>
- Apifox：导入 <http://127.0.0.1:8000/openapi.json>

更完整的测试说明和用例位于 `docs/03-测试/` 目录。

## 注意事项

- 不要提交 `.env`、虚拟环境、运行日志或 Python 缓存文件。
- 修改数据表结构后，需要同步更新 `init.sql` 和相应的迁移脚本。
- 运行接口测试前，请确认 MySQL 已启动且 `.env` 配置正确。
- 团队协作时建议在独立分支开发，并通过 Pull Request 合并代码。
