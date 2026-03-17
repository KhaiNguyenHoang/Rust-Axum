use axum::{Router, extract::Path, routing::get};
use tokio::net::TcpListener;

#[tokio::main]
async fn main() {
    let app = app();
    let addr = std::env::var("ADDR").unwrap_or_else(|_| "0.0.0.0:8080".to_string());
    let listener = TcpListener::bind(&addr).await.unwrap();
    println!("Server run on http://{}", addr);
    axum::serve(listener, app).await.unwrap();
}

fn app() -> Router {
    Router::new()
        .route("/", get(|| async { "Hello, World!" }))
        .route(
            "/{name}",
            get(|Path(name): Path<String>| async move { format!("Hello, {}!", name) }),
        )
        .route(
            "/{name}/{age}",
            get(|Path((name, age)): Path<(String, u8)>| async move {
                format!("Hello, {}! You are {} years old!", name, age)
            }),
        )
}
