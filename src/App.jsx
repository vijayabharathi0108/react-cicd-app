import './App.css'

function App() {
  return (
    <div className="app">
      <header className="header">
        <h2>CloudOps Dashboard</h2>
        <span className="status">● Application Online</span>
      </header>

      <main className="container">
        <section className="welcome">
          <p className="tag">CI/CD DEPLOYMENT PROJECT</p>
          <h1>Welcome to React Application</h1>
          <p>
            End-to-End CI/CD Pipeline using Jenkins, Docker,
            SonarQube, Trivy, Terraform and Amazon EKS.
          </p>
        </section>

        <h2 className="section-title">Pipeline Technologies</h2>

        <section className="cards">
          <div className="card"><h3>Jenkins</h3><p>Continuous Integration</p></div>
          <div className="card"><h3>Docker</h3><p>Containerization</p></div>
          <div className="card"><h3>SonarQube</h3><p>Code Quality Analysis</p></div>
          <div className="card"><h3>Trivy</h3><p>Security Scanning</p></div>
          <div className="card"><h3>Terraform</h3><p>Infrastructure as Code</p></div>
          <div className="card"><h3>Amazon EKS</h3><p>Kubernetes Deployment</p></div>
        </section>

        <footer>
          <p>Minor Project 5 | React CI/CD Deployment</p>
        </footer>
      </main>
    </div>
  )
}

export default App
