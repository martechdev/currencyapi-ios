import Foundation

public final class CurrencyApiClient {
    public struct Configuration { public let apiKey: String; public let baseURL: URL; public init(apiKey: String, baseURL: URL = URL(string: "https://api.currencyapi.com/v3")!) { self.apiKey = apiKey; self.baseURL = baseURL } }
    private let cfg: Configuration
    private let session: URLSession
    public init(configuration: Configuration, urlSession: URLSession = .shared) { self.cfg = configuration; self.session = urlSession }
    @available(iOS 15.0, macOS 12.0, *)
    public func latest(params: [String: String] = [:]) async throws -> [String: Any] {
        var comps = URLComponents(url: cfg.baseURL.appendingPathComponent("latest"), resolvingAgainstBaseURL: false)!; comps.queryItems = params.map { URLQueryItem(name: $0.key, value: $0.value) }
        var req = URLRequest(url: comps.url!); req.addValue(cfg.apiKey, forHTTPHeaderField: "apikey")
        let (data, resp) = try await session.data(for: req); try Self.validate(resp); return try Self.json(data)
    }
    public func status(completion: @escaping (Result<[String: Any], Error>) -> Void) {
        var req = URLRequest(url: cfg.baseURL.appendingPathComponent("status")); req.addValue(cfg.apiKey, forHTTPHeaderField: "apikey")
        session.dataTask(with: req) { data, resp, err in if let err = err { return completion(.failure(err)) }; do { guard let data = data, let resp = resp else { throw NSError(domain: "currencyapi", code: -1) }; try Self.validate(resp); completion(.success(try Self.json(data))) } catch { completion(.failure(error)) } }.resume()
    }
    private static func validate(_ response: URLResponse) throws { if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) { throw NSError(domain: "currencyapi", code: http.statusCode) } }
    private static func json(_ data: Data) throws -> [String: Any] { guard let obj = try JSONSerialization.jsonObject(with: data) as? [String: Any] else { throw NSError(domain: "currencyapi", code: -2) }; return obj }
}
