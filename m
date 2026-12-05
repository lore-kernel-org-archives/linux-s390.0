Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439748;
	b=jT0hinGfdmYgI+TvbSG7nfW3dz+3NeY1ZKIzk8siyxBsWQ3Ack45j7gaqvSvGBgdAns4
	 eUgYHmGVxA2JJ5wgCaw+WUH1cPbllS7bSm215EIIx6wRWCj3fWuARWwQmGGLybtrwNoEp
	 L+emFxTaoj8sd2ekYIpFwQrMgf7bIOjpxT8bUpzbzCgkwr10kXzuJodyYdhsLYruMcS6E
	 i4J1k3/SdMYtlvbShRIyklZ6PtdQWxZt6dhWTjJkpXJf1nIXA6tSft0mo3TMxnCzc67Lk
	 /jqnsLS6gR6bNkTwfogDR8lHzPDpHcRCp71cbfTLtM7Wr1TGNhE3tvzHFtjmVKkR3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DCGzLjNsQkHhUD1NXghGBsw3oafITzvTVnAQxSDbgRM=;
	b=gecsCEDtEtV+oPA/c3lleF0cbTJZ3Ikp5LC9PrxTgDvXbVnWDGZzv9pxdLTBZPTL8F6L
	 EL7sOKUvQnqMnHLy2M15MHO59vvjOryhjvWzJj7oAxCfKZJi+h1Th13KbrMAa4JT3K+ct
	 bVntrcckn2VH+eEBgNuwD6Mb3ax/O2wO0KdkHQPMQuljlPWsKdrXUfnPALpEruiUoGB7m
	 FWCHKDe33B6dKHx3M/BaK9mAZlYSM88EBDW8DQNVBfFRJQCtK39Qy7uhpFpMDhPHQEetE
	 sKowT+jwGJDFnmU66FZv+vYbxMUX6x1QWJeJ9akkRYd7S37DUlBcpMVZ8Gpn3aOkTtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foxilJ56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D526606A322
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 03:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foxilJ56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5EC1F00A07;
	Sat,  5 Dec 2026 03:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439747;
	bh=DCGzLjNsQkHhUD1NXghGBsw3oafITzvTVnAQxSDbgRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=foxilJ56ETpPAj0w/5n2maGplpfVljDYvnK+D9wqR27E552Hc4hcCn85i4iNYDXLm
	 thjwtb1v9AottuJUQz9XlMoWjLau+JTUtXa3z6N5lJOOuBbY0/xfkwGFOGkVk5YN+C
	 mdTLStSRj3yn8fnFVylhlSTfRoC/3WZo3zIWJ68+i7JhgEFTfzYPHtZcHlwu+vP0Ac
	 Uahyx7m4yIkqZ4+TJ88TaUiWQAzTay3+LRIvTd/Eml5NFopNcPoNlBNf316SnN9/zr
	 UUeCdlbp9su6G49W+U3RKJ90tcxhuc8L0LfCapKRmXeG+Wh+KXHFgOgF9cVVvYn0Df
	 u4kIf3Xav0ovQ==
Message-ID: <sashiko-outbox-250964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v5 03/10] net/iucv: fail sendmsg() with EPIPE
 once sending is shut down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-3-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
 <20261203-b4-disp-8029c32d-v5-3-0bce531e20d0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:02:27 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/iucv: plain sk_shutdown reads in iucv_sock_sendmsg() race
  with writers
--

commit 5b5347f236dbd775bba8a7293c92304aec4a4bad
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: fail sendmsg() with EPIPE once sending is shut down

This commit updates iucv_sock_sendmsg() to end the message-limit wait when
SEND_SHUTDOWN is set and re-check SEND_SHUTDOWN after the wait so it returns
-EPIPE instead of sending data or returning -ECONNRESET.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 4e69c7d6e3fb2..c955ecd0c5228 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -1053,10 +1053,16 @@ static int iucv_sock_sendmsg(struct socket *sock,=
 struct msghdr *msg,
> =20
>  	/* wait if outstanding messages for iucv path has reached */
>  	timeo =3D sock_sndtimeo(sk, noblock);
> -	err =3D iucv_sock_wait(sk, iucv_below_msglim(sk), timeo);
> +	err =3D iucv_sock_wait(sk, iucv_below_msglim(sk) ||
> +			     (sk->sk_shutdown & SEND_SHUTDOWN), timeo);
>  	if (err)
>  		goto fail;
> =20
> +	/* return -EPIPE if sending has been shut down meanwhile */
> +	if (sk->sk_shutdown & SEND_SHUTDOWN) {
> +		err =3D -EPIPE;
> +		goto fail;
> +	}

[Severity: Low]
Can these plain reads of sk->sk_shutdown race with iucv_callback_shutdown()?

iucv_sock_sendmsg() holds lock_sock(sk), which does not exclude tasklet
context acquiring only bh_lock_sock(sk) without checking
sock_owned_by_user(sk):

CPU0                                 CPU1
iucv_sock_sendmsg()                  iucv_callback_shutdown()
  lock_sock(sk)                        bh_lock_sock(sk)
  sk->sk_shutdown & SEND_SHUTDOWN      sk->sk_shutdown |=3D SEND_SHUTDOWN
                                         <-- data race

This creates an unmarked data race on sk->sk_shutdown that can trigger
KCSAN warnings.  Using READ_ONCE(sk->sk_shutdown), as sock_wait_for_wmem()
and sock_alloc_send_pskb() do, avoids the unmarked read race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-disp-80=
29c32d-v5-0-0bce531e20d0@proton.me?part=3D3
