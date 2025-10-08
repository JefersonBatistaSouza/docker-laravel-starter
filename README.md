# 🚀 docker-laravel-starter

Este projeto automatiza a criação de um ambiente Docker completo para executar projetos Laravel. Ele clona repositórios públicos, monta a imagem Docker e sobe um container configurado para rodar sua aplicação Laravel rapidamente.
---

## ⚙️ Pré-requisitos

Certifique-se de que você tem instalado e rodando em sua máquina:

* **Docker**
* **Docker Compose** (ou o plugin `docker compose` do Docker CLI)
* **Permissões `sudo`** para executar comandos Docker.

---

## 📝 Uso

1.  *Clone este repositório

```bash
git clone https://github.com/JefersonBatistaSouza/docker-laravel-starter.git
cd docker-laravel-starter.
 ```
2.  **Conceda permissão de execução:**
    ```bash
    chmod +x init.bash
    ```
3.  **Execute o script:**
    ```bash
    ./init.bash
    ```

O script pedirá as seguintes informações em sequência:

| Variável | Descrição | Exemplo |
| :--- | :--- | :--- |
| **Nome de usuário do GIT** | Seu nome para configuração do Git no container. | `Seu Nome` |
| **E-mail do GIT** | Seu e-mail para configuração do Git no container. | `seu.email@exemplo.com` |
| **Nome do repositório** | O nome do projeto. **ATENÇÃO:** Deve ser o mesmo nome usado para a **imagem** e o **container** no `docker-compose.yml`. | `meu-app-laravel` |
| **Nome da branch** | A branch do repositório a ser clonada. | `main` |
| **Usuário do repositório** | Usuário ou organização que detém o repositório. | `organizacao-dev` |
| **Root path** | O caminho que o servidor web deve usar como raiz (Document Root). | `/public` |

---

## 🐳 O que o Script Faz

1.  **Coleta de Dados:** Solicita as variáveis de configuração via linha de comando.
2.  **Build da Imagem:** Executa o `docker build`, passando as informações como **Build Arguments** e tagueando a imagem com o nome do repositório (`-t $GIT_NAME_REPOSITORY`).
3.  **Inicia o Container:** Executa `sudo docker compose up -d` para subir o serviço em *detached mode*.
4.  **Copia .env:** Copia o arquivo `.env` local para o diretório de trabalho do projeto dentro do container.
5.  **Abre o Navegador:** Tenta abrir `http://localhost:8080` automaticamente.


## Você pode personalizar:

O arquivo docker-compose.yml para alterar portas, volumes e serviços adicionais
O Dockerfile para instalar extensões PHP ou outras dependências
O script  **`init.bash`** para incluir novas variáveis ou passos no build
O seu **`docker-compose.yml`** deve usar o **mesmo nome do repositório** para a imagem e o container.
