Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842376;
	b=wDCPtn8hxZTVxL6/OOAYEElDSWUhUXBzPaGZgfLHF9ExqbUphj3EHk6r1b/0fisCLy6u
	 YHfz4e2lpTlnVabFmVbtUuCXHwt/bcdmTjz4Cld41hhNpQPI94s6Ddbykvb0Z2zmI+YhZ
	 QFuu+jFLQ2nVi73/xTha1fJaubfxyXqxRglGfbJjEO0nAygXj0dKdVy69JsEDxWM8Nopp
	 4ARn3Af+rCVj/a//txtKHdGNw8TNYdSJHvybSPuoe//hQTHt/fgzd9dFuM6McInG55RDO
	 5RQCQTwgSPPElI6F35j/jRWngA/+dtYIWRwkhJh6ZYD480aMBa7DR5h1HwImhFrHI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VOq2NC67W1Yfb1CIY2ECqtIKhadN94OaK8ocabooj1Y=;
	b=lwjC+vHTFTyj6tmtTVB9cYOGFGjlup/gN04lpSkw90ZRUgBQwb4KExRXl/Sx9wsTeU0l
	 foKDCEsfBIKkU2s8u6SYsnR6dS/IQW7LIxt21NrwuuFOS02LOJlH9gtoWb5FYOzi2QqVe
	 GAK6Vb9eT/r8iP+LJOLTepn+HhKXruo+k4Rb0575F4IbP+/wEvKQ72XWDmYIB80RFA/FC
	 jonYfQJ7NoNrr3PIj4MybrVIpWoV6HBDhpP/IOIYRWfYOAT5KFPag2tUcNqtHAA8lZydw
	 VHwSjzyHkOC/fS/5e0wPsBaHnm5VSpuG3FV9tpkPLJmeZv4lEnVvFJnKGLWuuY2sCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0MEpmE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA63606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0MEpmE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732FA1F000DA;
	Mon, 21 Dec 2026 08:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842376;
	bh=VOq2NC67W1Yfb1CIY2ECqtIKhadN94OaK8ocabooj1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0MEpmE+DaTsejiTFbW/GCypIW1nrY+p9kVSlOZ4mLVopPR2kjKzEkFJuaXYCcGt/
	 EkxWVEMR27PBjlyQ1WM5MMewZq3tFZfeSfbeocbGRgk62smEnw9e4gSDbWum9iMTPb
	 UjEL107LWoqto7UUmyqUBuxq/C2ziEalva9dYVGc7NK+6cHL8zgHnr+g5Tzy6ztaSn
	 y9xrILQvwwP83VNQ286371jQhs/4Yw2yfoqi4Wcp8LitdCM9remJ7P4opiRGmDZQpp
	 QJXMjM0mBQQWxvCqQTNlCUPGsWXfwRu8WYkcskOsQi8uS0xtM5AhojXI/uyRqgHhBm
	 1OS4fa1Ow16nQ==
Message-ID: <sashiko-outbox-281240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 09/10] net/iucv: decrement pendings when a
 pending frame's transmit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-9-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-9-fdf21043a3b3@proton.me>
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
Date: Mon, 21 Dec 2026 08:39:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/iucv: delayed TX error wakeup busy-spins __iucv_sock_wait()
--

commit 07c34565e53a91b2d9030bfe324e15e50d2cd9a2
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: decrement pendings when a pending frame's transmit fails

This commit decrements iucv->pendings in afiucv_hs_callback_txnotify() on
TX_NOTIFY_DELAYED_UNREACHABLE and TX_NOTIFY_DELAYED_GENERALERROR, and calls
iucv_sock_wake_msglim() once the count reaches zero.

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 60e3f73109f41..4b1bf00cf2cd0 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -2744,6 +2744,14 @@ static void afiucv_hs_callback_txnotify(struct soc=
k *sk, enum iucv_tx_notify n)
>  			sk->sk_state =3D IUCV_DISCONN;
>  			sk->sk_state_change(sk);
>  		}
> +		/* Counted when the device reported the frame as pending.
> +		 * Taken down after the state change: a sender woken here
> +		 * must not send behind the frame that failed.
> +		 */
> +		if ((n =3D=3D TX_NOTIFY_DELAYED_UNREACHABLE ||
> +		     n =3D=3D TX_NOTIFY_DELAYED_GENERALERROR) &&
> +		    atomic_dec_return(&iucv->pendings) <=3D 0)
> +			iucv_sock_wake_msglim(sk);

[Severity: High]
Can calling iucv_sock_wake_msglim() here cause a waiter in __iucv_sock_wait=
()
to busy-spin?

When a pending SYN fails with a delayed TX error while iucv_sock_connect()
is sleeping, sk->sk_state stays IUCV_BOUND and iucv_sock_connect_done()
remains false.  __iucv_sock_wait() calls prepare_to_wait() once before the
loop:

net/iucv/af_iucv.c:__iucv_sock_wait() {
	DEFINE_WAIT(__wait);
	...
	prepare_to_wait(sk_sleep(sk), &__wait, TASK_INTERRUPTIBLE);
	while (!(condition)) {
		...
		release_sock(sk);
		__timeo =3D schedule_timeout(__timeo);
		lock_sock(sk);
		...
	}
}

Once iucv_sock_wake_msglim() wakes sk_sleep(sk), autoremove_wake_function()
sets current to TASK_RUNNING and removes __wait.  Subsequent iterations call
schedule_timeout() in TASK_RUNNING and spin the CPU until the send timeout
expires (40 seconds by default, or forever with SO_SNDTIMEO of 0).

Moving prepare_to_wait() inside the while loop in __iucv_sock_wait() would
avoid the busy-spin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D9
