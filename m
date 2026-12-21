Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842374;
	b=OJU1yzxTQfrzw8MVXFDCosA2hsF+DnPK1TOdlsMT/JRqim8zakbrqfXSoeDbU12ndLK7
	 2creP3RkZCIzp3fNJmLFVSZ/2pOiTps5WELWov/Er19Qa1zzZluYw3YVaLUAl7EJ5T1xO
	 hla7ikY8OhD/AzD6WY5fqwg2sIeFq6YYwvVjPqOv6lf2UyHwE632vONd8pbicxLfiMJh8
	 DOU/QHCCw2w9377KKN4TOEqLnwDWdWr01+MVrasIfvUcguZxua8djGnBl0B7F1TK0UfqI
	 RAd9TisQgAKr1vA6dFtXWtHzwME+PY+4bK2wdg5szLEFmoDxy5JoP3CTGeK5iKT/Vdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qR9t55Umy4xEygG+TXP2zCXe23WoeZ+OO4QMmoZFUWM=;
	b=vD0L8/1Qub7qf2zglxkwV+sOFfHY0D751SSC0FwWVNmVPD9N5ujdP+lVUETINgnNUjpT
	 Daxzw4F/NZ9orI1EUXC8OpZgiv7CFRgm9RKUy0bVI9lG0Zu6LWLdac6USzuacJL0heXCM
	 fonT5L/weEoWcSys9sVFoJKvUMeEgQveQiUUBK1cIMUxOawYCiVXefTFtJ+fhfnp2uc5t
	 f323JeZHCaMs2rQYkWFH2Ncib5m9leZIwDA9KHZ2LrnDpJlwCBeBaOMSnYXBv5NVL3lty
	 uFLTtdJJpp76Ogse197avtf7S+cBVkWGWsPuMNHsnhKGxWWjUasLMXmGOgHiEpR3ljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF35u+8P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E646A606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF35u+8P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847461F000DA;
	Mon, 21 Dec 2026 08:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842373;
	bh=qR9t55Umy4xEygG+TXP2zCXe23WoeZ+OO4QMmoZFUWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eF35u+8PSFrNqntXsK7b3d6C1kY50SIgYE03RBj5sjOkmW5NbMwQoKiCXR9rm4Ztp
	 Fj3fXDZM12D5JljB9pzbYml5TQ8ndWl31YLjl1KeNS9gBpFtAXqzUXnz9Saoawn9GY
	 BMsGssMcyHO4WiQrEw55J0ZhWLt2La/KqDIhRrWMRPHaPWe63lAAKouaykvROgJNnl
	 z1c5vuIZFiyLWvkFwu8u58eWM4pYI2HwA48UgWTrIoCwJknngFPxFwRHAQGw11B8N7
	 36tTcvepMGzHWS4Hxm6txp14fxtGn00hVd078uaVCZqb0dfP43OgWuLtcqglyQjFb/
	 iGqFt4MLfVCpw==
Message-ID: <sashiko-outbox-281235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 04/10] net/iucv: run recvmsg() under the
 socket lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-4-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-4-fdf21043a3b3@proton.me>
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
Date: Mon, 21 Dec 2026 08:39:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/iucv: iucv_sock_recv_skb() wakes on EPOLLOUT due to
  unfiltered wait
- [Low] net/iucv: unmarked lockless read of sk_state in
  iucv_sock_recv_skb()
--

commit 4afe852043fa4d8b2c6181c4083e62346f2fe781
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: run recvmsg() under the socket lock

This commit takes the socket lock in iucv_sock_recvmsg() and replaces
skb_recv_datagram() with a new iucv_sock_recv_skb() helper that sleeps in
sk_wait_event() with the lock released.  It also drops the socket lock in
iucv_sock_sendmsg() while waiting for send memory.

Link: https://lore.kernel.org/all/20260724222917.134769-1-hexlabsecurity@pr=
oton.me/

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index c955ecd0c5228..9a98d032e46c3 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c

[ ... ]

> @@ -1266,6 +1276,61 @@ static void iucv_process_message_q(struct sock *sk)

[ ... ]

> +static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, in=
t *err)
> +{
> +	long timeo =3D sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
> +	struct sk_buff_head *queue =3D &sk->sk_receive_queue;
> +	DEFINE_WAIT_FUNC(wait, woken_wake_function);

[Severity: Medium]
Can using woken_wake_function() directly here cause spurious reader wakeups
on EPOLLOUT?

Previously skb_recv_datagram() waited with receiver_wake_function(), which
ignores wakeups whose poll key lacks EPOLLIN | EPOLLERR.  AF_IUCV uses the
default sock_def_write_space(), which emits EPOLLOUT whenever a TX skb is
freed and sock_writeable(sk) is true.

On classic z/VM IUCV with SO_IPRMDATA_MSG and skb->len <=3D 7,
iucv_sock_sendmsg() calls consume_skb() while holding lock_sock(sk), so
every sleeping reader wakes directly into sk_wait_event()'s lock_sock(sk)
collision, checks an empty receive queue, and sleeps again.

Wrapping woken_wake_function() in a helper that skips poll keys without
EPOLLIN | EPOLLERR would restore the old filtering while preserving
sk_state_change (NULL key) wakeups.

[ ... ]

> +		add_wait_queue(sk_sleep(sk), &wait);
> +		sk_wait_event(sk, &timeo,
> +			      READ_ONCE(queue->prev) !=3D last ||
> +			      READ_ONCE(sk->sk_err) ||
> +			      (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
> +			      sk->sk_state !=3D IUCV_CONNECTED, &wait);
> +		remove_wait_queue(sk_sleep(sk), &wait);

[Severity: Low]
Should sk->sk_state in the sk_wait_event() condition use READ_ONCE(), like
the other three clauses?

sk_wait_event() calls release_sock(sk) before evaluating the condition, so
this plain load is a data race with concurrent writers such as
__iucv_sock_close() and afiucv_hs_callback_fin().

The earlier plain reads of sk->sk_shutdown and sk->sk_state in the loop
also race with BH callbacks like iucv_callback_connrej(), which write them
without checking sock_owned_by_user(sk).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D4
