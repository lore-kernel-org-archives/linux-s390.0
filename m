Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842375;
	b=NJufk5i1ULuvzlkc1Beq3BnxZE/h7aSRYyuSYpISKPoZCIVYQbTB3LNgwCUVvA48d+NT
	 7B+xYjkdmjWdzRqVQhZRcoLHXbFemSHvd68zQFNiGijc529Up5Cc0D7uE645YE5m2b4MY
	 MXk6kLqkdpRlLqsFrn4GPc2iulbp0xlm3iF8CbPD44CvosvOFDGG23B0r21+44A7gDNWf
	 7fdPorJ/CAUOHdWrXLNqWyR6MJOmjqDKhjic8AOfam0Xoa03qkqYgWatbxqLEvskA1aqX
	 7ihrHPgThqiWm9g+EktTbZNwDfDOkuMDfcPEgUTSlgObrYcFHP99jisnXDPImrhUYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrP3B71rOtSVOFwAUMcLB1TbGORg6NojsqibyJpKYew=;
	b=iDqGynZyeTMWOU3jPrTuDjl2MMoXM8D7bLQXktCZJiffGIg/nqENlXnXmBoaMiV5Dnd6
	 sV65AiUHhxqUG7sTrVgy4BFlSNH3vc/4LKWcQWygkdRtadRog8YimkvGiy9yoGlzdT/s7
	 1je908K+uVPf9kOsHlJL6RdBUPALpZqNIbVtVeC1lq/TTIimCfMUNvxo7Z4X4ahrTJMp/
	 P4xEJzJhSwylOxkLcVH5zyaCacLoPArp5Ul6XOh14fm8uoaXHmwwuKqnLpCOtGmmBQ+IB
	 jtmA1H+Q99G52Zp+cZeALt5aHdOWvOkAtZZonleP2gkpSV2efQ3LDoJcSRkJrp1leuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt+YmiXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBC9606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt+YmiXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087011F000DA;
	Mon, 21 Dec 2026 08:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842375;
	bh=MrP3B71rOtSVOFwAUMcLB1TbGORg6NojsqibyJpKYew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mt+YmiXMT2havj6D9FgeyuX5ag7h19GP6LMBgJ1Q9a7UJwkhSm/3Ck2YDiMeID/+h
	 T03q/scfKCNTuRbD0cVm+xwAqa2KQ83zBT39dR2JH1Tyr894+t5ptNF4FLOxXm+cFM
	 vKNowQreKVUcD5gBhflCrLz61zy95Tgehk+dsOqOOQiYLdTu6kMeqPucw8Pp+gqKip
	 1rJw4hL4pc8BEe+wlXIdYVyn66FpDGVEB+ZQvplv+Y3RhSh5aMzJKWrr0tB8RaeL7V
	 jYKK/DttvvCZWUsT03ljuo/0Ue5DpwxbRmlClmV+7OXQ6h/8vORtMgPZkgfkjdVqPw
	 juXRDZFYpSdOQ==
Message-ID: <sashiko-outbox-281238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 07/10] net/iucv: set RCV_SHUTDOWN under the
 socket spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-7-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-7-fdf21043a3b3@proton.me>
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
Date: Mon, 21 Dec 2026 08:39:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/iucv: iucv_sock_shutdown() holds sk_lock.slock across
  skb_queue_purge()
--

commit b41e849ec58d6d181f8eebfad4c67d63338e1b4c
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: set RCV_SHUTDOWN under the socket spinlock

This commit updates sk->sk_shutdown and purges sk->sk_receive_queue under
sk->sk_lock.slock on HiperSockets shutdown, and marks the concurrent
sk->sk_shutdown accesses in iucv_sock_recvmsg() and afiucv_hs_callback_rx()
with WRITE_ONCE() and READ_ONCE().

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index b21b5c8b4ffc2..060d1be15205d 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c

[ ... ]

> @@ -1722,16 +1722,28 @@ static int iucv_sock_shutdown(struct socket *sock=
, int how)
>  			iucv_send_ctrl(sk, AF_IUCV_FLAG_SHT);
>  	}
> =20
> -	sk->sk_shutdown |=3D how;
> -	if (how =3D=3D RCV_SHUTDOWN || how =3D=3D SHUTDOWN_MASK) {
> -		if ((iucv->transport =3D=3D AF_IUCV_TRANS_IUCV) &&
> -		    iucv->path) {
> -			err =3D pr_iucv->path_quiesce(iucv->path, NULL);
> -			if (err)
> -				err =3D -ENOTCONN;
> -/*			skb_queue_purge(&sk->sk_receive_queue); */
> +	if (iucv->transport =3D=3D AF_IUCV_TRANS_HIPER) {
> +		/* Set the bit and purge under sk_lock.slock: a frame handled
> +		 * on arrival tests RCV_SHUTDOWN under it, also while this
> +		 * task owns the socket, and one that passed the test would
> +		 * be queued after the purge. A frame that waited runs when
> +		 * the owner releases the socket, not in between.
> +		 */
> +		spin_lock_bh(&sk->sk_lock.slock);
> +		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | how);
> +		if (how =3D=3D RCV_SHUTDOWN || how =3D=3D SHUTDOWN_MASK)
> +			skb_queue_purge(&sk->sk_receive_queue);
> +		spin_unlock_bh(&sk->sk_lock.slock);
> +	} else {
> +		sk->sk_shutdown |=3D how;
> +		if (how =3D=3D RCV_SHUTDOWN || how =3D=3D SHUTDOWN_MASK) {
> +			if (iucv->path) {
> +				err =3D pr_iucv->path_quiesce(iucv->path, NULL);
> +				if (err)
> +					err =3D -ENOTCONN;
> +			}
> +			skb_queue_purge(&sk->sk_receive_queue);
>  		}
> -		skb_queue_purge(&sk->sk_receive_queue);
>  	}
> =20
>  	/* Wake up anyone sleeping in poll */

[Severity: Medium]
Does skb_queue_purge(&sk->sk_receive_queue) need to run under
sk->sk_lock.slock?

skb_queue_purge_reason() splices the queue and drops list->lock before
freeing the skbs, so calling it under spin_lock_bh(&sk->sk_lock.slock)
holds the spinlock across the full freeing loop (up to 65535 frames via
SO_MSGLIMIT) while afiucv_hs_rcv() in softirq spins on bh_lock_sock(sk).

afiucv_hs_rcv() holds bh_lock_sock(sk) across both the RCV_SHUTDOWN test
and queueing in afiucv_hs_callback_rx().  Unlocking sk->sk_lock.slock
after WRITE_ONCE() still orders the purge against RX frames, while
deferred backlog frames wait for release_sock(sk).

Moving the purge outside sk->sk_lock.slock also avoids duplicating the
RCV_SHUTDOWN check and purge across the HiperSockets and z/VM branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D7
