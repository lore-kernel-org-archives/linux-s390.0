Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842376;
	b=H/fY5ERyarBH1htIF0dlBREH9vsMTnMoCovfB7u/bQjN4VQvizMNkOSWFKvRperSqfy7
	 Zh8q96BzCERWW3HKKiZ6eC0IomuwEvK9i12YV9ASvYH7u8YzbD6II9z39MNBtmDOiw/Wl
	 Wp03QY4YxbIhMyEC5qLROlcqPA2QOMbANwn/zniHiO5RwGqBFDe8cqSoTPhou2gXOmvVK
	 x9TFsxWpvtKUPOZeFqy/WwZ5+qBck0M2q3okcJK6cO05hSK4QqrDDHjx7hKWUlVTgHhuO
	 aZwR/KvtziurnYF09WFuRCmaNmp0i79EfguWdV27NGug06kr9Q6xvxdnjRsAd4s9+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GP3JhWTekKazI07mmxa1N1xOWfoExC1vCWwZy9ZS10s=;
	b=k2GFdAGZYtI1uezpFiDHMTgOO9D5L38ad0f9ZpuJDJILoceUlV4LOxrlqVZfILN8PXtD
	 +J6l2IIpMDPexn1GXyOOGGy/zlxMo4X+3zUPd1kJLwXLkRfzY05QLE59eHEy8Pkpcircd
	 rNGLNibKWLo0YEX8zCTuDYfK+SW+K5EatZSkF5m4wzoqCK5RkkmjwTvJqS5BSGXawD6vt
	 xDA1Lmquo/11DZQ56k99jUKQ87tXFnGo3kzYDzbmxEiH3Gjpaq3cEkXoQaa9ACi3RSWPD
	 OhHPINddkfv9vZEPozwn5bhNoN9myVZVyjs7rBH5t8HaFjIlDKZAsKG24p1vliiMVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPLh7Kfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EB606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPLh7Kfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98031F000DC;
	Mon, 21 Dec 2026 08:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842376;
	bh=GP3JhWTekKazI07mmxa1N1xOWfoExC1vCWwZy9ZS10s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPLh7Kfe+K4KRDEnTsJFdym8T3STv8J1dfSkIJbq0AMO9fYQ7tEg1xW19AFC4uK+5
	 ZkgnQUp7Vg0ySoHrlwTzM9trxH9tjrf7x7WVnR++2XSCvH+rjnh9JwN0nXPc8/Dlww
	 r8FU1CkzkCtVyDfkfdSmExq2rD10Q9SOxse4etdmUjaCYwDHUALPUlvwQO+Hy6TQN4
	 celUNklyDqSP21x8bIZbEAmrwE/KwNXtLW97G6F1BSP9UjUx6hoHu213iZ14uEAx0t
	 pzLohXOTG3Akcs11Z+v4aoN/JDQcuxhxCfs5ZDTqYN9gD3IenG5J74lB0b0XQDuwNd
	 Or1N6kgtnxYow==
Message-ID: <sashiko-outbox-281239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 08/10] net/iucv: return EOF to a reader
 parked when the peer closes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-8-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-8-fdf21043a3b3@proton.me>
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
Date: Mon, 21 Dec 2026 08:39:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net/iucv: premature EOF race with in-flight RX in
  iucv_sock_recv_skb()
- [Medium] net/iucv: unordered sk_state and sk_shutdown writes in
  afiucv_hs_fin()
- [Low] net/iucv: unlocked plain queue and state reads in
  iucv_sock_recv_skb()
--

commit 02a080772cdbd852760a0aea99caf48ce00c0658
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: return EOF to a reader parked when the peer closes

This commit sets RCV_SHUTDOWN in afiucv_hs_fin() so poll() reports peer
close events, and updates iucv_sock_recv_skb() to check for newly queued
frames and return EOF instead of -ENOTCONN when a parked reader finds an
empty disconnected socket.

Link: https://lore.kernel.org/netdev/51a4a40a-f34b-4d41-b049-69aa53f4dcf5@l=
inux.ibm.com/ [1]

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 060d1be15205d..60e3f73109f41 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -75,6 +75,8 @@ static void afiucv_hs_synfin(struct sock *sk)
>  static void afiucv_hs_fin(struct sock *sk)
>  {
>  	sk->sk_state =3D IUCV_DISCONN;
> +	/* as a TCP FIN: EOF for a reader, EPOLLRDHUP for poll() */
> +	WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
>  	sk->sk_state_change(sk);
>  }

[Severity: Medium]
Can a concurrent poll() miss EPOLLRDHUP, EPOLLRDNORM, and EPOLLHUP here?

afiucv_hs_fin() sets sk->sk_state =3D IUCV_DISCONN before setting
RCV_SHUTDOWN in sk->sk_shutdown with no ordering barrier, whereas
lockless iucv_sock_poll() checks sk->sk_shutdown before checking
sk->sk_state =3D=3D IUCV_DISCONN:

CPU0 (iucv_sock_poll)          CPU1 (afiucv_hs_fin)
read sk->sk_shutdown (0)
  no RDHUP/HUP/RDNORM
                               sk->sk_state =3D IUCV_DISCONN
read sk->sk_state (DISCONN)
  mask |=3D EPOLLIN  <-- misses EPOLLRDHUP/EPOLLRDNORM/EPOLLHUP
                               sk->sk_shutdown |=3D RCV_SHUTDOWN
                               sk->sk_state_change(sk)

iucv_sock_poll() also reads sk->sk_shutdown three separate times with
plain loads, so a concurrent write can yield EPOLLIN | EPOLLRDNORM
without EPOLLRDHUP or EPOLLHUP and trigger KCSAN data races.

Setting RCV_SHUTDOWN before sk->sk_state with release semantics, paired
with a single READ_ONCE()/acquire snapshot in iucv_sock_poll() as
tcp_fin() and tcp_poll() do, would avoid both races.

[ ... ]

> @@ -1466,7 +1469,22 @@ static struct sk_buff *iucv_sock_recv_skb(struct s=
ock *sk, int flags, int *err)
>  		if (!timeo)
>  			break;
>  		if (sk->sk_state !=3D IUCV_CONNECTED) {
> -			*err =3D -ENOTCONN;
> +			/* read first an skb that came in since the look above:
> +			 * the state can change, with no socket lock, just after
> +			 * a frame was queued
> +			 */
> +			if (READ_ONCE(queue->prev) !=3D last)
> +				continue;
> +			/* disconnected and nothing this call can read (the
> +			 * look skips a zero-length skb a MSG_PEEK read has
> +			 * already returned): EOF
> +			 */
> +			if (sk->sk_state =3D=3D IUCV_DISCONN &&
> +			    skb_queue_empty(&iucv_sk(sk)->backlog_skb_q) &&
> +			    list_empty(&iucv_sk(sk)->message_q.list))
> +				*err =3D 0;
> +			else
> +				*err =3D -ENOTCONN;
>  			break;
>  		}
>  		if (signal_pending(current)) {

[Severity: Medium]
Can a parked recvmsg() return premature EOF while an accepted
HiperSockets frame is still being enqueued?

iucv_sock_recv_skb() holds only lock_sock(sk), while afiucv_hs_rcv()
under bh_lock_sock(sk) dispatches data frames directly to
afiucv_hs_callback_rx() even when sock_owned_by_user(sk) is true.

Meanwhile, afiucv_hs_callback_txnotify() (and afiucv_netdev_event())
set sk->sk_state =3D IUCV_DISCONN without lock_sock(sk), bh_lock_sock(sk),
or iucv->message_q.lock:

CPU0 (recv_skb)          CPU1 (hs_callback_rx)    CPU2 (hs_callback_txnotif=
y)
lock_sock(sk)
__skb_try_recv_datagram
  empty; saves last
                         bh_lock_sock(sk)
                         sk_state =3D=3D CONNECTED
                         skb_pull / sk_filter
                                                  sk_state =3D IUCV_DISCONN
                                                  sk_state_change(sk)
queue->prev =3D=3D last
queues empty -> *err =3D 0
returns EOF  <-- premature EOF
                         lock(message_q.lock)
                         __sock_queue_rcv_skb

When userspace closes the socket on EOF, the frame queued by CPU1 is
silently lost.

[Severity: Low]
Are the plain reads of backlog_skb_q and sk->sk_state here data races?

iucv_sock_recv_skb() calls skb_queue_empty(&iucv_sk(sk)->backlog_skb_q)
with only lock_sock(sk) held, performing an unmarked load while
afiucv_hs_callback_rx() and iucv_process_message() enqueue onto
backlog_skb_q under iucv->message_q.lock.

sk->sk_state is also read twice with plain loads while
afiucv_hs_callback_txnotify() writes it without lock_sock(sk),
triggering KCSAN reports and allowing the compiler to reload sk->sk_state
between the two checks.

Snapshotting sk->sk_state once with READ_ONCE() and using
skb_queue_empty_lockless() would avoid these data races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D8
