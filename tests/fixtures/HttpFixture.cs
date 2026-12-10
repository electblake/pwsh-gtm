using System.Collections.Generic;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Google.Apis.Http;
using Google.Apis.Services;
using Google.Apis.TagManager.v2;

public sealed class GtmHttpFixture : IHttpClientFactory
{
    public Queue<HttpResponseMessage> Responses = new Queue<HttpResponseMessage>();
    public List<string> Requests = new List<string>();

    public void AddResponse(string json, HttpStatusCode status = HttpStatusCode.OK)
        => Responses.Enqueue(new HttpResponseMessage(status) {
            Content = new StringContent(json, Encoding.UTF8, "application/json")
        });

    public TagManagerService CreateService()
        => new TagManagerService(new BaseClientService.Initializer {
            ApplicationName = "gtm-tests",
            HttpClientFactory = this,
            DefaultExponentialBackOffPolicy = ExponentialBackOffPolicy.None
        });

    public ConfigurableHttpClient CreateHttpClient(CreateHttpClientArgs args)
        => new ConfigurableHttpClient(new ConfigurableMessageHandler(new Handler(this)));

    private sealed class Handler : HttpMessageHandler
    {
        private readonly GtmHttpFixture fixture;
        public Handler(GtmHttpFixture fixture) { this.fixture = fixture; }

        protected override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken token)
        {
            fixture.Requests.Add(request.RequestUri.AbsoluteUri);
            return Task.FromResult(fixture.Responses.Dequeue());
        }
    }
}
