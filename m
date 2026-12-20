Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754354;
	b=LGD0aS4RRqD+vaL0pMB2FcF+RIGCPKWvrWrDMW9c/KKyWKqWzsL3n1YAonkmCfHulp8w
	 2SOFjn49GVeKM956E8BquUUSBv5Rs8sktq3cwBMVpDs7+LEVNk4gUScTYBGh8KOaPBCnJ
	 MB0Vg0CVPIXaPa+3oaM9s+cyWZ5F/kDM1EjXMxK9XtwhMXMEpHZ79+90wGwFnqCGniVoz
	 RNURQ0j6v7Q6YaLVzHwJ2WHAlvoL3aONUa2dBuv05Uzv6qjqo81+4T6oxI51Rruv4YVDY
	 0nXGGFMZHl6KVeVg/+WB1bZF36QcSKtFJMr8R0rPo6X13trV0LBGIn1w008ccOWVnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d0md/w1rp1u+ZYyww8f1F5dr+QTkjQWU3JloG86A7/c=;
	b=gPkBTea0iYZPommIedRoyS+zWY8vxF3WGtOWSD7iWOETU+Tfm6KAk1/57Hk3i8LwQAPz
	 GWjVa5RLZSfuj0xIGpfxbyxgZIn1hB6l91CZoRwvuV4ORA3uZorxYw+Znmgh5e4JLq1CZ
	 IvIT2BeVbnm9lp8SIwQ4/yjoT9dmPuxb3FBFNOCkMUtbsv1JC+k1F0ldo3MinBuf5jjs/
	 Q7LWGV8mheSVJiLf6eorNHR0ZH7MYQ2HG3SowAawStCx3a+L91nkeN5+GrZNlWOWTBE1u
	 OGxRxEyZnuUQqsUhlcKUY3kAZYqAs3t9j12/Va3MPaRftSBbrKXQq6fRs/b+3qvfozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbwiIGHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA71A606A31A
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbwiIGHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272211F000D9;
	Sun, 20 Dec 2026 08:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754354;
	bh=d0md/w1rp1u+ZYyww8f1F5dr+QTkjQWU3JloG86A7/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lbwiIGHPV5rn+inMtfgLprsHYqWhVQGP23hwnllTinExMGUkjrmZwWjzehMcti3j/
	 l3tSmun+XxrotdBha5INejc9AP/wYGe2zIclAKcm8fCqK5Zv39MtaIkPk2CftBGhsb
	 RZlXT0JdEJsZKIJ1hOY/CSNMxql+EIIr4EX6yHajjy98nncrYcEsdtbeIT7cvF8n27
	 ninU/qJQLfS9WDlJ9eGsoL6giWEg7rM5WAb9oN4p0Wha8a/C+lLpij/uvz3/Y1FdLa
	 coA6Fu1YUxP78VkfOarMBlquBalw69Qam9EmCMI2DB7rLeeSR7TIQiG6jinUDguwFn
	 dkrZbDS/KbrsQ==
Message-ID: <sashiko-outbox-280155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/iucv: reconcile the socket state when
 connect() severs the path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
References: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me>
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
Date: Sun, 20 Dec 2026 08:12:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/iucv: unconverted -ERESTARTSYS after IUCV_DISCONN in
  iucv_sock_connect()
- [Low] net/iucv: sk->sk_state data race between connect() and connrej
  callback
--

commit c7455bb84f9a3530ceecc6fad0c0eb4c56287c29
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: reconcile the socket state when connect() severs the path

This commit transitions an AF_IUCV socket to IUCV_DISCONN after
iucv_sever_path() in iucv_sock_connect() if a racing connack set the state
to IUCV_CONNECTED.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index ce13fe3c85b52..654056c6a05c4 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -789,8 +789,16 @@ static int iucv_sock_connect(struct socket *sock, st=
ruct sockaddr_unsized *addr,
>  	if (sk->sk_state =3D=3D IUCV_DISCONN || sk->sk_state =3D=3D IUCV_CLOSED)
>  		err =3D -ECONNREFUSED;
> =20
> -	if (err && iucv->transport =3D=3D AF_IUCV_TRANS_IUCV)
> +	if (err && iucv->transport =3D=3D AF_IUCV_TRANS_IUCV) {
>  		iucv_sever_path(sk, 0);
> +		/* A connack may have landed while the wait was unwinding; the
> +		 * path is gone, so the socket must not still claim it.
> +		 */
> +		if (sk->sk_state =3D=3D IUCV_CONNECTED) {
> +			sk->sk_state =3D IUCV_DISCONN;
> +			sk->sk_state_change(sk);
> +		}
> +	}

[Severity: Medium]
Should err be converted from -ERESTARTSYS to -EINTR when transitioning
sk->sk_state to IUCV_DISCONN?

When SO_SNDTIMEO is {0, 0} (sk->sk_sndtimeo =3D=3D MAX_SCHEDULE_TIMEOUT) an=
d a
signal interrupts iucv_sock_wait(), __iucv_sock_wait() returns -ERESTARTSYS
via sock_intr_errno().  If iucv_callback_connack() lands before
iucv_sever_path() finishes, this block moves sk->sk_state to IUCV_DISCONN
while still returning -ERESTARTSYS.

With SA_RESTART, connect() is automatically restarted and
iucv_sock_connect() immediately fails on the IUCV_DISCONN state with
-EBADFD instead of returning -EINTR to userspace.

[Severity: Low]
Can the check and update of sk->sk_state still race with
iucv_callback_connrej()?

iucv_sever_path() only calls iucv_path_sever() (and serializes on
iucv_table_lock) when it wins xchg(&iucv->path, NULL).  If a connack is
followed by iucv_callback_connrej() winning that xchg(), connect()'s
iucv_sever_path() returns immediately:

CPU0                              CPU1
iucv_sock_connect()
  lock_sock(sk)
                                  iucv_callback_connack()
                                    sk->sk_state =3D IUCV_CONNECTED
                                  iucv_callback_connrej()
                                    bh_lock_sock(sk)
                                    iucv_sever_path(sk, 1)
                                      xchg(&iucv->path, NULL) -> path
  iucv_sever_path(sk, 0)
    xchg(&iucv->path, NULL) -> NULL
  if (sk->sk_state =3D=3D IUCV_CONNECTED)
    sk->sk_state =3D IUCV_DISCONN     sk->sk_state =3D IUCV_DISCONN
                                      <-- data race

Because iucv_callback_connrej() only holds bh_lock_sock(sk) and
iucv_sock_connect() holds lock_sock(sk) without sk->sk_lock.slock, the
plain accesses to sk->sk_state race under KCSAN and can trigger a duplicate
sk->sk_state_change() wakeup.  Serializing the state check and update under
sk->sk_lock.slock (with BH disabled) would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-disp-2c=
508754-v2-1-7895d7e943a4@proton.me?part=3D1
