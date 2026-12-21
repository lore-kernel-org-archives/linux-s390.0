Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842377;
	b=rHH6bovsxwoLxFLh9BmNh0i3M4mzy9azn0xn6RlqwPrqLweioCOagI2Qmq49uK5cZvOW
	 i0s3KpiA5OC/83U94Ra6IlEuZZkLa5zP20Hu7nkMv8vNTIBBiYQiInnoT19J5xf46PZDc
	 nDftq6tmNXCOha0OmbvyXFz9tXY1pNiV9wLuQYpnciWdOdOJxRFoHp8P9hePLFOjeSkcO
	 1lKYBesthHzi3IKnsdFnVOm7LuVw1OiTWa4hOTWVGI2cQTcztZvCw/YA1eusKb1iaVR3S
	 jppQIZ6wVERgoN4JVDGvzesMsQtQdkoyp9/m8RtEcWZ9XqHCTM4fyL37tzhEEuHYF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oUlZeTs2vp8EJeBOsrAHIEl6q/8qVQlER6SfHxct03U=;
	b=lppBU5OpGunak2io5diSEVv5Vl3AOePhqPtu9XpQuD18e8KcznTiE7r0q4ef0/I8iWHc
	 ikk3Q8alDPEotL3x3pFw8w8hwZYYU/na70BblIQu9ZuBoMUiVKhRfPNoRKZiSGEORQv4k
	 /30Rtk9eVezgao/NLhQiCwIVgXSl13V1ZACtXiZlniuhNiotBdVLELGhLYzB8ePzABmh9
	 zqeMeNA3aKkEk47SnnRFBuuINrVzO7R+nwGgZD3ipvjwfmPKNG4ISTEub3pxVIQAAE8oq
	 vv7lQpoIHjuVe+J7RKWEsVYHviHMElM6YBbQ0dybSIcwQ8tEP4buSGGj2Hcj5KHkTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlZAeVVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93141606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlZAeVVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314341F000DA;
	Mon, 21 Dec 2026 08:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842377;
	bh=oUlZeTs2vp8EJeBOsrAHIEl6q/8qVQlER6SfHxct03U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IlZAeVVt/iaJHNnbOhWK37DC7a7xmacG2Sr9Ej6HCfDRNARKYHHB2yh9/jQ4BC4vb
	 h/A6EX3Z9nMCeGT6K+trdHGKR6q3KAq3I9SE+9IPPJa+/OZQJllv0J2xDN9if0990c
	 ghnmybg6qDtQFn9lvZjbk3tB/PZUe4qNmFJXfe8Hk0fhHkz7d3qBvEv1n8fXab2Qin
	 15JdJ6GWaJMcJjW1iyk0ph5/rj4U0P93wmxQ+UkLMvU+7gL83j3uHZgEEph4lwqiDU
	 MdcN7xfzr3wJkKkg9FSnvB4bhFIxFZdEyV58vXSG+xzBYfjpI0T7B97kM/FfTMXnti
	 jIEkRhEHPvuzg==
Message-ID: <sashiko-outbox-281241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 10/10] net/iucv: forget a SYN that the device
 reports unreachable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-10-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-10-fdf21043a3b3@proton.me>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net/iucv: syn_sent ABA race applies stale hs_pending and
  sk_backlog
- [Medium] net/iucv: concurrent connect() hijacks destination during
  wait
- [Medium] net/iucv: unlocked double read of sk_state in
  afiucv_hs_callback_txnotify()
- [Medium] net/iucv: race in afiucv_hs_callback_txnotify() vs synack()
  corrupts state
- [Low] net/iucv: data race on msglimit between setsockopt and backlog
  add
- [Low] net/iucv: data race on msglimit in setsockopt() vs
  afiucv_hs_backlog_add()
--

commit 81c6483c694879cf9d5d74ebddfd3a1db42d04fe
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: forget a SYN that the device reports unreachable

This commit clears iucv->syn_sent in afiucv_hs_callback_txnotify() when a
HiperSockets device reports TX_NOTIFY_UNREACHABLE or
TX_NOTIFY_DELAYED_UNREACHABLE for an IUCV_BOUND socket, allowing a later
connect() to send a new SYN and SO_MSGLIMIT to be updated beforehand.  It
also switches reads of iucv->syn_sent under the socket lock to READ_ONCE().

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 4b1bf00cf2cd0..f65c7d110f8b0 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c

[ ... ]

> @@ -930,8 +930,8 @@ static int iucv_sock_connect(struct socket *sock, str=
uct sockaddr_unsized *addr,
> =20
>  	lock_sock(sk);
> =20
> -	/* A HiperSockets socket sends one SYN: wait for the reply to it */
> -	if (iucv->syn_sent) {
> +	/* The SYN is out: wait for the reply to it */
> +	if (READ_ONCE(iucv->syn_sent)) {
>  		err =3D 0;
>  		if (memcmp(iucv->dst_user_id, sa->siucv_user_id, 8) ||
>  		    memcmp(iucv->dst_name, sa->siucv_name, 8))

[Severity: Medium]
Can an ABA transition on iucv->syn_sent inside lock_sock(sk) apply a stale
SYN reply and backlogged data frames from Peer A to a new connect() for
Peer B?

If a prior connect() to Peer A returned -EAGAIN before the unreachable
notification ran, a retry to Peer B can race with RX softirq and
afiucv_hs_callback_txnotify() right after taking lock_sock(sk):

CPU0 (connect to B)          CPU1 (RX softirq)         CPU2 (txnotify)
lock_sock(sk)
                             afiucv_hs_rcv()
                               afiucv_hs_record()
                                 hs_pending |=3D SYNACK
                               sk_backlog <- data
                                                       sk_state =3D=3D IUCV=
_BOUND
                                                       syn_sent =3D false
if (READ_ONCE(syn_sent))
  /* false */
dst =3D Peer B
afiucv_hs_send(SYN)
  syn_sent =3D true
afiucv_hs_apply()
  /* syn_sent is true */
  afiucv_hs_synack()  <-- applies Peer A's SYN|ACK to Peer B
release_sock(sk)      <-- delivers Peer A's data frames

Because syn_sent goes true -> false -> true without release_sock(sk) running
in between, afiucv_hs_apply() sees syn_sent set again and does not mask off
AF_IUCV_PEND_SYNREPLY.  The socket connects using Peer A's window and
delivers Peer A's backlogged data frames while SYN #2 remains in flight to
Peer B.

[Severity: Medium]
Can a concurrent connect() hijack the destination of a blocking connect()
that is still waiting in iucv_sock_wait()?

Clearing iucv->syn_sent in afiucv_hs_callback_txnotify() leaves sk->sk_state
in IUCV_BOUND, so the original connect() stays in iucv_sock_wait() with the
socket unlocked:

CPU0 (connect to A)              CPU1 (txnotify / connect to B)
lock_sock(sk)
dst =3D Peer A; send SYN #1
iucv_sock_wait()  /* unlocks */
                                 afiucv_hs_callback_txnotify()
                                   WRITE_ONCE(syn_sent, false)
                                 iucv_sock_connect(Peer B)
                                   /* syn_sent is false */
                                   dst =3D Peer B; send SYN #2
                                 ... Peer B sends SYN|ACK ...
                                 afiucv_hs_synack()
                                   sk_state =3D IUCV_CONNECTED
iucv_sock_wait() wakes
return 0  <-- connected to Peer B, not Peer A

Before this patch, the second connect() was rejected with -EALREADY while
syn_sent remained true.  Now the first caller returns 0 even though Peer A
was unreachable and the socket connected to Peer B.

> @@ -1819,7 +1819,7 @@ static int iucv_sock_setsockopt(struct socket *sock=
, int level, int optname,
>  		switch (sk->sk_state) {
>  		case IUCV_BOUND:
>  			/* the SYN gave the peer msglimit as its window */
> -			if (iucv->syn_sent) {
> +			if (READ_ONCE(iucv->syn_sent)) {
>  				rc =3D -EINVAL;
>  				break;
>  			}

[Severity: Low]
Does clearing iucv->syn_sent without clearing iucv->hs_pending introduce a
data race on iucv->msglimit between iucv_sock_setsockopt() and
afiucv_hs_backlog_add()?

While iucv_sock_setsockopt(SO_MSGLIMIT) holds lock_sock(sk), RX softirq
under bh_lock_sock(sk) can record AF_IUCV_PEND_SYNACK before
afiucv_hs_callback_txnotify() clears syn_sent:

CPU0 (setsockopt)            CPU1 (RX softirq)          CPU2 (txnotify)
lock_sock(sk)
                             afiucv_hs_rcv(SYN|ACK)
                               hs_pending |=3D SYNACK
                                                        syn_sent =3D false
if (READ_ONCE(syn_sent))
  /* false */
iucv->msglimit =3D val  <--    afiucv_hs_backlog_add()
  /* data race */              limit =3D iucv->msglimit + 1

Because AF_IUCV_PEND_SYNACK stays set in iucv->hs_pending, arriving data,
SHT, or WIN frames still pass afiucv_hs_stray() and read iucv->msglimit
without synchronization against the write in iucv_sock_setsockopt().

[Severity: Low]
Is the plain write to iucv->msglimit in iucv_sock_setsockopt() now exposed
to a KCSAN data race against the plain read in afiucv_hs_backlog_add()?

Previously, syn_sent only reverted to false inside afiucv_hs_send(), after
which iucv_sock_connect() released lock_sock(sk) and drained any pending
AF_IUCV_PEND_SYNACK before setsockopt() could run.  Now that txnotify()
clears syn_sent asynchronously, iucv_sock_setsockopt() can write
iucv->msglimit without sk_lock.slock or WRITE_ONCE() while softirq reads it
without READ_ONCE().

[ ... ]

> @@ -2743,6 +2743,14 @@ static void afiucv_hs_callback_txnotify(struct soc=
k *sk, enum iucv_tx_notify n)
>  		if (sk->sk_state =3D=3D IUCV_CONNECTED) {
>  			sk->sk_state =3D IUCV_DISCONN;
>  			sk->sk_state_change(sk);
> +		} else if ((n =3D=3D TX_NOTIFY_UNREACHABLE ||
> +			    n =3D=3D TX_NOTIFY_DELAYED_UNREACHABLE) &&
> +			   sk->sk_state =3D=3D IUCV_BOUND) {
> +			/* An IUCV_BOUND socket has sent nothing but its SYN.
> +			 * Forget a SYN that is reported unreachable: the next
> +			 * connect() sends another.
> +			 */
> +			WRITE_ONCE(iucv->syn_sent, false);
>  		}
>  		/* Counted when the device reported the frame as pending.
>  		 * Taken down after the state change: a sender woken here

[Severity: Medium]
Can this second unlocked read of sk->sk_state race with a transition out of
IUCV_BOUND and cause both branches to be skipped?

qeth_notify_skbs() calls afiucv_hs_callback_txnotify() without holding
lock_sock(sk) or sk->sk_lock.slock, while afiucv_hs_synack(),
afiucv_hs_synfin(), and iucv_sock_listen() update sk->sk_state concurrently:

CPU0 (txnotify)                      CPU1 (RX softirq)
if (sk->sk_state =3D=3D IUCV_CONNECTED)
  /* reads IUCV_BOUND -> false */
                                     afiucv_hs_synack()
                                       sk->sk_state =3D IUCV_CONNECTED
else if (... &&
         sk->sk_state =3D=3D IUCV_BOUND)
  /* reads IUCV_CONNECTED -> false */  <-- skips both branches

In addition to being a KCSAN data race, an IUCV_BOUND to IUCV_CONNECTED
transition between the two loads causes txnotify() to skip both the
disconnect and the syn_sent clear.  Reading sk->sk_state once with
READ_ONCE(), or serializing with sk_lock.slock, would avoid the double-read
hazard.

[Severity: Medium]
Can an unsynchronized race between afiucv_hs_callback_txnotify() and
SYN|ACK handling leave an IUCV_CONNECTED socket with syn_sent cleared?

Because afiucv_hs_callback_txnotify() runs without sk_lock.slock, it can
race with afiucv_hs_callback_synack() (or afiucv_hs_apply()) so that the
socket transitions to IUCV_CONNECTED while syn_sent is cleared to false:

CPU0 (txnotify)          CPU1 (RX softirq)       CPU2 (connect)
                                                 sk_state =3D=3D IUCV_BOUND
sk_state =3D=3D IUCV_BOUND
                         afiucv_hs_callback_synack()
                           READ_ONCE(syn_sent)
                           sk_state =3D IUCV_CONNECTED
syn_sent =3D false
                                                 lock_sock(sk)
                                                 READ_ONCE(syn_sent)
                                                   /* false */
                                                 dst =3D new peer
                                                 send SYN  <-- connected sk

Since iucv_sock_connect() checks sk->sk_state before lock_sock(sk) and does
not re-check it under the lock, a racing connect() that passed the initial
check while IUCV_BOUND sees syn_sent =3D=3D false, overwrites dst_user_id a=
nd
dst_name on the connected socket, and sends a bogus SYN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D10
