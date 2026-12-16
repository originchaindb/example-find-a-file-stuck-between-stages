# Find a file stuck between stages

**Media transcoding** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3905) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-file-stuck-between-stages)

**Which video skipped an essential step?** A video pipeline records upload, conversion and release. A waiting job is ordinary. A released job with no conversion record needs attention.

Picture three stamps on a ticket. A missing middle stamp matters a lot more when the last stamp is already present.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-file-stuck-between-stages.git
cd example-find-a-file-stuck-between-stages
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | uploaded | encoded | released |
| --- | --- | --- | --- |
| A | 1 | 1 | 1 |
| B | 1 | 0 | 0 |
| C | 1 | 0 | 1 |
| D | 1 | 1 | 0 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.jobs` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id
FROM unishop.jobs
WHERE uploaded = 1
AND encoded = 0
ORDER BY id;
```

Find uploads without a completed conversion. Both B and C appear. They look alike until you inspect the last step.

### 2. Answer the question

```sql
SELECT id
FROM unishop.jobs
WHERE released = 1
AND encoded = 0;
```

Require a release flag with no conversion. C is the inconsistent job. B is simply waiting at this moment.

```json
[
  {
    "id": "C"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Check the event timestamps before assuming a stage was skipped. Some messages travel faster than others.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
