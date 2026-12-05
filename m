Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439748;
	b=rYemvCK18W0ao5TaBo0djMLa+Y6Y17GIuDRSOavCyAEuZah74JU6zd70I8BsSLKN/rnl
	 sTHZ/mUHOA8dZ8MMwwRQS8Eco5I4kDiw5BXlmj4LqMYKrz2SVoq8FFHrMMBdKhl3u+Ng7
	 fJ+9Arh3wyf9SHdgzpTzr2q5Hqa2kRN27pH2M/O9NDnbzARaetd/q0vm930AS09O97J++
	 NlBRzfJAGmXM3yt1GkRLPg53qzxOS9d32xWQGwy2qT3XYD6yznATimZMfEnqvyf88/GIU
	 9VtcYyfF9V1VfzO2MBakFqXKk/qlSKqaK1ufjezeGRdoCW44+3FjAPfQbA29XQHmbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=970Yt/Y5WNQa5zyK3UV+EZM+Koy1sqdzhga0HJTkKAA=;
	b=T93IhggyEVQcmiViC3lQvf6Aa42vT0iO4oR14rFScKBzTCb5yMN/q/0vgiXdBqu/emGC
	 W0chXdq7vmRJH0C+PP6OptCaGoS+s2toy4FhCkPdmrh66OtY5jC3WUGShgvyerNboaR/Y
	 P7H/oSCC5DlOzB0+PMTexwMM5TNtkrZBOe+QaoO4qcwMnyULJBS4OafK1+dtHMms4YM5Y
	 OEIwCBgTB9fBeNoOfDoUqqBiNU8u1+SDinWSzYw88hL5Wh4azEqu8/QAjO0eCNo6yIS7/
	 oJ+1XNdswuHI6bcZX0nNGG/C88GKmOcI9FibS+VonoE2RbPQ5prO81WVlwOy6DlVQSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7xtB5ZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F25A606A322
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 03:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7xtB5ZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1641F0092B;
	Sat,  5 Dec 2026 03:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439748;
	bh=970Yt/Y5WNQa5zyK3UV+EZM+Koy1sqdzhga0HJTkKAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q7xtB5ZC5Phbg77MXtQv9tershupgAELkIYDZAwi8BMS5TNV5Q9OLzeDthsUcRRjN
	 kBetLIXZQxLYuD7cPbcqvFm4WJ+AM3vyc0A2A67G+FrETYKGmxV1oXPeJn7XO+Xhx0
	 yrt8NUNOhDshV2U/Fb1vhiV5y9dth7EPOtuCJjZVWgoyUaU7rcQvO7Ni2NCPRBGYsA
	 73sX2wxkrr1OzpyZbb75mar/2P0BlU/X24xiU7oFhKN6ba3GQACD6LcSQGEUav7k+k
	 eoomuVVULghhEezfJoRp9CrYZTq2jZBn0wSDwrsp1EKdStpr0zys0SmXLtRPXZ2m2h
	 gY9h6rw3zPplA==
Message-ID: <sashiko-outbox-250965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v5 04/10] net/iucv: run recvmsg() under the
 socket lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-4-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
 <20261203-b4-disp-8029c32d-v5-4-0bce531e20d0@proton.me>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net/iucv: busy-spin in iucv_sock_recv_skb() on peeked
  zero-length skb
- [Medium] net/iucv: iucv_sock_recv_skb() wakes on EPOLLOUT due to
  unfiltered wait
- [Low] net/iucv: unmarked lockless read of sk->sk_state in
  iucv_sock_recv_skb()
--

commit 274b7c63e2b5c54126741c2a48f6cd8e150d1e73
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: run recvmsg() under the socket lock

This commit acquires lock_sock() in iucv_sock_recvmsg() and replaces its
blocking skb_recv_datagram() call with a new iucv_sock_recv_skb() helper
that sleeps in sk_wait_event() with the socket lock released.  It also
releases the socket lock in iucv_sock_sendmsg() while waiting for send
memory.

Link: https://lore.kernel.org/all/20260724222917.134769-1-hexlabsecurity@pr=
oton.me/

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index c955ecd0c5228..9c4bac738e67c 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c

[ ... ]

> @@ -1266,6 +1276,54 @@ static void iucv_process_message_q(struct sock *sk)
>  	}
>  }

[ ... ]

> +static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, in=
t *err)
> +{
> +	long timeo =3D sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
> +	struct sk_buff_head *queue =3D &sk->sk_receive_queue;
> +	DEFINE_WAIT_FUNC(wait, woken_wake_function);

[Severity: Medium]
Does woken_wake_function() here cause spurious reader wakeups and
lock_sock() contention on full-duplex sockets?

Previously, skb_recv_datagram() waited with receiver_wake_function(), which
filtered out wakeups without EPOLLIN | EPOLLERR.  woken_wake_function()
ignores the poll key, while sock_def_write_space() sends EPOLLOUT on every
freed transmit skb whenever sk_wmem_alloc < sk_sndbuf / 2.

On classic z/VM IUCV with SO_IPRMDATA_MSG and skb->len <=3D 7,
iucv_sock_sendmsg() calls consume_skb() synchronously while holding
lock_sock().  That wakes sleeping readers on every send, forcing them to
contend on lock_sock(), check an empty receive queue, and sleep again.

Wrapping woken_wake_function() with a poll-key check for EPOLLIN | EPOLLERR,
like receiver_wake_function(), would avoid this regression.

> +	struct sk_buff *skb;
> +
> +	for (;;) {
> +		skb =3D skb_recv_datagram(sk, flags | MSG_DONTWAIT, err);
> +		if (skb || *err !=3D -EAGAIN)
> +			break;
> +		if (sk->sk_shutdown & RCV_SHUTDOWN)
> +			break;
> +		if (!timeo)
> +			break;
> +		if (sk->sk_state !=3D IUCV_CONNECTED) {
> +			*err =3D -ENOTCONN;
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			*err =3D sock_intr_errno(timeo);
> +			break;
> +		}
> +		add_wait_queue(sk_sleep(sk), &wait);
> +		sk_wait_event(sk, &timeo,
> +			      !skb_queue_empty_lockless(queue) ||

[Severity: Medium]
Can !skb_queue_empty_lockless(queue) cause a blocking MSG_PEEK read to
busy-spin forever if a zero-length shutdown skb is left on the queue?

On classic z/VM IUCV, peer shutdown(SHUT_RDWR) queues a zero-length skb and
runs iucv_callback_shutdown() in tasklet context.  iucv_sock_recvmsg()
updates sk_shutdown under lock_sock() only, while iucv_callback_shutdown()
uses bh_lock_sock() without checking sock_owned_by_user():

CPU0                              CPU1 (tasklet)
iucv_sock_recvmsg(MSG_PEEK)
  lock_sock(sk)
  __skb_try_recv_from_queue()
    skb->peeked =3D 1
                                  iucv_callback_shutdown()
                                    bh_lock_sock(sk)
                                    load sk_shutdown (0)
  sk_shutdown |=3D RCV_SHUTDOWN
                                    sk_shutdown =3D SEND_SHUTDOWN
                                    bh_unlock_sock(sk)
  release_sock(sk)

iucv_sock_recvmsg(MSG_PEEK)
  __skb_try_recv_from_queue()
    skips peeked 0-len skb -> -EAGAIN
  sk_wait_event(..., !skb_queue_empty_lockless(queue) || ...)
    condition true, skips wait_woken()  <-- spins forever

Because the peeked zero-length skb stays queued and RCV_SHUTDOWN was lost,
sk_wait_event() never sleeps or decrements timeo.  The caller spins at 100%
CPU, ignoring SO_RCVTIMEO and risking a soft lockup on non-preemptible
kernels, until a signal, disconnect, or new packet arrives.

Pre-patch skb_recv_datagram() avoided this regression by checking
READ_ONCE(queue->prev) !=3D last.  Using __skb_try_recv_datagram() to check
READ_ONCE(queue->prev) !=3D last here, and serializing sk_shutdown updates
with sk->sk_lock.slock, would fix both parts.

> +			      READ_ONCE(sk->sk_err) ||
> +			      (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
> +			      sk->sk_state !=3D IUCV_CONNECTED, &wait);

[Severity: Low]
Should sk->sk_state use READ_ONCE() here?

sk_wait_event() releases the socket lock before evaluating the condition, so
sk->sk_state is read locklessly while __iucv_sock_close() or softirq
callbacks can update it, causing a KCSAN data race.  READ_ONCE(sk->sk_state)
would match the sibling sk_err and sk_shutdown checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-disp-80=
29c32d-v5-0-0bce531e20d0@proton.me?part=3D4
