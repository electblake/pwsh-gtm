using System.Threading;
using System.Threading.Tasks;
using Google.Apis.Auth.OAuth2;
using Google.Apis.Auth.OAuth2.Flows;
using Google.Apis.Util.Store;

namespace GoogleTagManager;

public sealed class InteractiveCodeReceiver : LocalServerCodeReceiver
{
    public TaskCompletionSource<string> LoginUrl { get; } = new(TaskCreationOptions.RunContinuationsAsynchronously);
    public TaskCompletionSource<bool> ContinueLogin { get; } = new(TaskCreationOptions.RunContinuationsAsynchronously);

    protected override bool OpenBrowser(string url)
    {
        LoginUrl.SetResult(url);
        return ContinueLogin.Task.GetAwaiter().GetResult();
    }

    public Task<UserCredential> AuthorizeAsync(GoogleAuthorizationCodeFlow.Initializer initializer, string user, IDataStore store)
        => Task.Run(() => GoogleWebAuthorizationBroker.AuthorizeAsync(
            initializer, initializer.Scopes, user, true, CancellationToken.None, store, this));
}
