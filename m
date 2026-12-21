Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842373;
	b=Nww0X0O8IHCzEs5BZ1BYF2tL0N74Gl/xD1ySedbgziXFrYhWiL3C3hKZyrYaQrSwyIqm
	 /r8ETMJMtDUCp2UXvVV5WvDLDIfygDdRyPBxZqNo6tXoS8gS9gXv/OFdGtyMtC3qYcfmF
	 IlNxI3rBrEl5HoYM+NOWded9wZvrjyxv48ABOL3RZQ302Xgy6jgx4NuVrjpsWMJ13+JGc
	 5ypAFmVxOGNwL9YJDjw9FnjlFuygee53YxadlJp9lEDBMcfW6F8mpez26sjnvS2AJ8jbT
	 1/A16eOToc63uJGyiFYkg0yJcXSrCfstaO6JZf20nhRv1QeQ+E9WF8ArLmLn+W7eRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pHWXnuv1zb6Njevp0GPYV6t2PMwTTg+e5cKy5DTkf6U=;
	b=I4gjQbeTFM7kH1yFEgTkDKddXNeiTKZcvfOIlPh4vHUZba3jxbB/tQDf1tEcuV9z52gg
	 gZovsmrUryDohHFFrPqW82z9xv7ESYXfpbsMY8IAVfxDPfgxfUVlaVOhAexLNJe9BdFOr
	 1aBWtqqDbviPWF0NU7dsT3DxAMsbcRYQ5zhx58amwK6Y5PYZItdMVv/yDNpFGFZfOZT9u
	 04d7D3gcyKELiyyauKCjwru1QSgHFCJQK6dyQ9A9fjk4N7v18RZ5blDEsAdJPEoDoqTId
	 E48TH0Bh89qsEwC6rs06qVYvWeri0gKJqS+fSQoi8NA4wj1sJ9QhaVdovYsHrctwBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+suSG+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F616606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+suSG+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27761F000D9;
	Mon, 21 Dec 2026 08:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842373;
	bh=pHWXnuv1zb6Njevp0GPYV6t2PMwTTg+e5cKy5DTkf6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+suSG+0DcjeF8Ujmk3+XyaI7gjO7b5vIkT8Qr+JzcHuPyy9aureOidw6EIpwXY2k
	 sQF1gk1NmPRaxQ44ccHmiFl3wUsXbFUv0bymD2bpvvqQPMXCESil0Yf6ZvqLlXSIT5
	 eHytCdmce0ZQK8yJaWAXWwSjMGsrSlJlkdbmVJ5QhYbBaTgLJfP87dn5vhpcLI8AVK
	 uI7TKAF3kHSr2n5J+qsuv3a+g5g6kFOtbaUkUH+b1LW3wuu7GDhTeBTQVD3IZf8wQe
	 FU1xsXmZvD/mm1jkTjsYzcQNgdhcsctB/QzDtQmHoZWK1lKARs1EnV5jJF5mZwMUyg
	 WkhvJ77dRRxCQ==
Message-ID: <sashiko-outbox-281234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 03/10] net/iucv: fail sendmsg() with EPIPE
 once sending is shut down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-3-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-3-fdf21043a3b3@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:39:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/iucv: plain sk_shutdown reads in iucv_sock_sendmsg() race
  with writers
--

commit 89d914f7c8781b1dc6056a27af94c85106fed13c
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: fail sendmsg() with EPIPE once sending is shut down

This commit wakes iucv_sock_sendmsg() from its message-limit wait when
SEND_SHUTDOWN is set and checks sk->sk_shutdown again after the wait so
it returns -EPIPE instead of waiting or sending after shutdown.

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
Should these reads of sk->sk_shutdown use READ_ONCE()?

iucv_sock_sendmsg() holds lock_sock(sk), which leaves sk->sk_lock.slock
unlocked while sk->sk_lock.owned is set.  On a z/VM path quiesce,
iucv_callback_shutdown() takes only bh_lock_sock(sk) without checking
sock_owned_by_user(sk) and writes sk->sk_shutdown |=3D SEND_SHUTDOWN.

Because sk->sk_shutdown is read without READ_ONCE() here, this forms a
data race with that concurrent write and triggers KCSAN warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D3
