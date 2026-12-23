Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984888;
	b=D3kh2/ptgh5P+cqc5Mr6RFZrdEW1CCtabtoStIA5k/DXsRXl0JsXFaugQDKHnjINBOA8
	 s47QTJS8VNhEzRXZA0RNYFYd6HaJ0dbS3CKVhOPBFfOiNMjnLJJ6nCo6MWSFAo0bKIkMM
	 zypzwoBpedGeCAEaQ7LNjv/XnlbxcgOloZdm9gVa5T0wwSyhINwXxdBUN4WOzgSP4P9Wo
	 gXGRR2qLY+rEaJ/xW2MFVPF5BU8ZrEwRNkRRfrU+2G5ekabPWPNqEtUv2ztpgY6h6U0sh
	 1EJVRHL43RcxmReivum3EhUmiHgM9KOYRlwKRzIOXpUgK7HIOUJxbPCeiydR9Sua+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984888;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Mu09KhzKFras4DpFs+KilWoXJB+VCSrq7jV8gaG1Dq4=;
	b=CYyaO8TvObZb0btVAf1PzvFitxAWUxD1hKEm9AM9jAwQzwqysPKkIfrjMU5sGUitlK5C
	 K5wdI/R9Pp3erpooa9J7pt5otD91vEIIt6ndv6PcBuKwg0Lf1amxAcypZO9ZFCunPM4Qc
	 R9qydP9zLTGTvHwAhONwg+7TyQjfBTV2kbH7KKgB9+Z52jIZTL3wVNXaW0x1NhAyoGEIQ
	 7+l317E6cbmwnw+ClZ/jtIZcPzp6nMcGUoN4wlmoWSOOQT7I//BNLikV//r9fXaZWVS4l
	 PAuYGGA/Z+91bUJ9eOUKGpoA7wkznwGi6EayCroztEKsYoogVOUaszz5h7s2+DxKY/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU3lhrvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5673C606A68D;
	Wed, 23 Dec 2026 00:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU3lhrvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8157C1F000DE;
	Wed, 23 Dec 2026 00:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984888;
	bh=Mu09KhzKFras4DpFs+KilWoXJB+VCSrq7jV8gaG1Dq4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LU3lhrvKwP3tsY0b1itxzFbXmwVJxbctDUNk50k1anr7NamJHPRe6ZX0w3jHRPUxO
	 A2neip2CRMJsrfKoteJVfKBfxA1eEBH+aN/z3UVBcn99BT67TrTiSLjH0k1vhCtZU9
	 /Z/r2Hz/Wh6x/jwT045Dn74VGPb1XrKD4dGM0JlGF7YeM4EEtFZqMly1TA746qsx0v
	 e61obXnSqfKb98om+Ht+xkXKkIdqcSKacVi5rzEVyVpgOlfEK15L9tJ9j5dfJF6FGw
	 YArJ1fDpFmdTs2FXYKZFgguQfbAkqvW4Gnd0DaqvuLPe1g0ZUNvNQ/snNhf4GyDvrY
	 4z3+dj4esnvnA==
Subject: Re: [PATCH net v2] net/iucv: reconcile the socket state when
 connect() severs the path
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: kuba@kernel.org, wintera@linux.ibm.com, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, davem@davemloft.net,
 hidayath@linux.ibm.com, netdev@vger.kernel.org, nagamani@linux.ibm.com,
 linux-s390@vger.kernel.org, horms@kernel.org, twinkler@linux.ibm.com,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 00:14:47 +0000
Message-ID: <179798488711.179043.11383135053382852375@kernel.org>
In-Reply-To: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
References: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix's correctness argument ("Once the sever has returned,
  the iucv tasklet runs no callback for the path") assumes the socket…
- [Medium] The commit body understates what the bug does.
- [Medium] The patch puts sk_state right only after iucv_sever_path() has
  returned, so a CONNECTED-with-NULL-path window remains.

--

net/iucv: reconcile the socket state when connect() severs the path

This patch handles a connack that arrives between iucv_sock_wait()
failing and the iucv_sever_path() call in iucv_sock_connect(). If the
socket is still IUCV_CONNECTED after the sever, it is moved to
IUCV_DISCONN, so it no longer claims a connection whose path is gone.

> it no longer has. A later sendmsg() or poll() reads iucv->path->msglim
> through the NULL pointer in iucv_below_msglim(). The sever runs on

[Severity: Medium]
Does this sentence cover the full impact? AF_IUCV depends on S390. The
test notes after the --- separator say the NULL access lands in lowcore
and does not fault. Later calls then run real IUCV operations with a
struct iucv_path read from address 0, not just a read of msglim.

iucv_sock_shutdown() checks only sk_state before it sends:

net/iucv/af_iucv.c:iucv_sock_shutdown() {
    ...
	if ((how == SEND_SHUTDOWN || how == SHUTDOWN_MASK) &&
	    sk->sk_state == IUCV_CONNECTED) {
		if (iucv->transport == AF_IUCV_TRANS_IUCV) {
			...
			err = pr_iucv->message_send(iucv->path, &txmsg,
				IUCV_IPRMDATA, 0, (void *) iprm_shutdown, 8);
    ...
}

iucv_sock_sendmsg() reads iucv->path->flags and passes iucv->path to
iucv_send_iprm() or pr_iucv->message_send(). Either way,
__iucv_message_send() then does:

	parm->dpl.ippathid = path->pathid;

So the IUCV SEND goes out on a path id taken from lowcore. The notes
mention this ("sent an IUCV SEND on path 0"), but that text does not go
into git.

Every IUCV user in the guest shares the path id space. An unprivileged
user could send the 8 byte shutdown message, or a sendmsg() payload, on
a path that may belong to another connection.

Could the commit message mention shutdown() and the misdirected IUCV
SEND? Stable and CVE triage rely on that information.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index ce13fe3c85b52..654056c6a05c4 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -789,8 +789,16 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
>  	if (sk->sk_state == IUCV_DISCONN || sk->sk_state == IUCV_CLOSED)
>  		err = -ECONNREFUSED;
>  
> -	if (err && iucv->transport == AF_IUCV_TRANS_IUCV)
> +	if (err && iucv->transport == AF_IUCV_TRANS_IUCV) {
>  		iucv_sever_path(sk, 0);
> +		/* A connack may have landed while the wait was unwinding; the
> +		 * path is gone, so the socket must not still claim it.
> +		 */
> +		if (sk->sk_state == IUCV_CONNECTED) {
> +			sk->sk_state = IUCV_DISCONN;
> +			sk->sk_state_change(sk);
> +		}

[Severity: Medium]
Can a lockless poll() still see IUCV_CONNECTED with a NULL path? The
state is fixed only after iucv_sever_path() returns, but the connack can
land during the sever:

iucv_sock_connect()
  iucv_sever_path(sk, 0)
    xchg(&iucv->path, NULL)
    pr_iucv->path_sever()
      iucv_path_sever()
        spin_lock_bh(&iucv_table_lock)   <- waits for the tasklet

iucv_tasklet_fn() (holding iucv_table_lock)
  iucv_path_complete()
    path = iucv_path_table[ipc->ippathid]   <- still registered
    iucv_callback_connack()
      sk->sk_state = IUCV_CONNECTED;

The notes describe this ordering: "the sever waited for the callback,
which set IUCV_CONNECTED before the sever returned".

>From that point until the new sk->sk_state = IUCV_DISCONN store, the
socket is IUCV_CONNECTED with iucv->path == NULL. That span covers the
rest of the sever hypercall, iucv_path_free() and the message_q drain.

iucv_sock_poll() takes neither lock_sock() nor bh_lock_sock(), so a
second thread can reach this during the window:

iucv_sock_poll()
  iucv_below_msglim()
	if (sk->sk_state != IUCV_CONNECTED)
		return 1;
	if (iucv->transport == AF_IUCV_TRANS_IUCV)
		return (atomic_read(&iucv->skbs_in_xmit) < iucv->path->msglim);

It then reads msglim through NULL. sendmsg() and shutdown() are not
affected because they take lock_sock().

The patch does shrink the window from permanent to transient. Would
closing it fully need iucv_callback_connack() and the failed connect to
be serialised? For example, connack could check under bh_lock_sock()
that path is still iucv->path. The other option is for readers to
tolerate a missing path.

iucv_callback_connrej() uses the same order: iucv_sever_path() first,
then the state change. So the pattern is not limited to this spot.

As a minor point, the tasklet writes sk_state and connect() and poll()
read it with plain accesses. KCSAN will likely flag that.

> +	}
>  
>  done:
>  	release_sock(sk);

[Severity: High]
The commit message says "Once the sever has returned, the iucv tasklet
runs no callback for the path". Does that still hold when two threads
call connect() on the same socket and it ends up with more than one
registered path?

iucv_sock_connect() checks the state before lock_sock() and does not
check it again after taking the lock:

	if (sk->sk_state != IUCV_OPEN && sk->sk_state != IUCV_BOUND)
		return -EBADFD;
	...
	lock_sock(sk);

iucv_sock_wait() drops the socket lock while it sleeps, so this can
happen:

thread A
iucv_sock_connect()
  afiucv_path_connect()      <- pathA in iucv_path_table[], private = sk
  iucv_sock_wait()           <- releases lock, state still IUCV_BOUND

thread B (passed the same unlocked check)
iucv_sock_connect()
  lock_sock(sk)
  afiucv_path_connect()
    iucv->path = iucv_path_alloc(...)   <- overwrites pathA
  iucv_sock_wait()           <- O_NONBLOCK, fails immediately
  iucv_sever_path(sk, 0)     <- severs pathB, iucv->path = NULL

The state is still IUCV_BOUND, so the new check does nothing.

A connack for pathA then goes through iucv_path_complete() and
iucv_callback_connack(). That sets IUCV_CONNECTED without checking that
path == iucv->path, and wakes thread A.

Thread A sees IUCV_CONNECTED with err == 0 and skips the sever. Its
connect() returns success with iucv->path == NULL. Later sendmsg(),
poll() and shutdown() calls then hit the NULL path and the misdirected
IUCV SEND. iucv_sock_create() has no capability check, so an
unprivileged process can do this.

Is pathA also leaked here? __iucv_sock_close() severs only iucv->path.
After close() frees sk, pathA stays in iucv_path_table[] and
handler->paths, with private pointing at the freed sock. A later sever
from the peer on pathA would run this on freed memory:

iucv_callback_connrej()
	bh_lock_sock(sk);
	iucv_sever_path(sk, 1);
	sk->sk_state = IUCV_DISCONN;

The rx and shutdown callbacks on pathA have the same problem.

The missing recheck under lock_sock() is older than this patch. However,
the fix relies on a one-path-per-socket invariant that this race breaks.

Could iucv_sock_connect() recheck the state under lock_sock() and refuse
a second connect while one is in progress? For example, it could return
-EALREADY if iucv->path is already set.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-b4-disp-2c508754-v2-1-7895d7e943a4%40proton.me
