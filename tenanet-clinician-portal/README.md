# TenaNet Clinician Portal

Vue 3 + Vite portal for the WellSync API.

## Run locally

```sh
npm install
npm run dev
```

The API client defaults to `http://localhost:8000/api/v1`. Override it by setting `VITE_API_URL` in a local `.env` file, including the API version path, for example:

```text
VITE_API_URL=https://api.example.test/api/v1
```

Protected API calls include the stored Bearer token and active facility context, plus request ID and language headers. The backend remains responsible for authorization.
