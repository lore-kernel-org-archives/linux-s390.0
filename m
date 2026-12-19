Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647756;
	b=hEGgyWaHobemFDz8BdLaC1kWgTujzYHmefyxFmZPl7q2FA9J+YcIEbOc8FcCMm8MiP79
	 wwBS74SYEq0td1Wc9PGsXD0tyGTXVRJFb0fz/ebc9kpbrAOV4Gu4g2rfdwzJhQ9bN4wfR
	 8Hem1+BwDiRAQyi2mCAs9oMrDboPtGoEvTyw5NZsm5WLW5QoqvRYx5UZBxDsf6xM8CssR
	 c7wa0ssjvKrP8fmDEKHsY8sNxJYZnqYd0EAEfyt4GTGk8F8tdPehfV3C5ZZ3oWRlWUJx1
	 wQRAdZybi0wQN/RhlBbfLpD06ISWPNrWtZbumjZ+uSJBXG8CFlRkJUOL+xrXk/ZMkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647756;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PBQePlJe5TiWn2ddgriNd21wWAkMjpdOWMb1lsXvFgg=;
	b=Lqkkwatly2OPtCRQEBm+BW8dhsPVR1XKQYomrCqxLIm8LjOSI5p41h5XCk9SKy5VCdt7
	 0ymFqNanILIDu5gWKHaxEn9FeK2HGrCVWJ4YRJsN7nz/A0ed5J+5BvWjyertRhlJuIA64
	 3lqmdXw3895iQ99GSdnXhaeAQeTcgG7OeRKo7bdS0j5zaE7FxQ7nqn81rKiPHDXpSDtHT
	 BSCpL9gmAs9cAWGHZ+CJ+n3wOHGfaUaTcH/N5Zhw0hxdAkxMNMq2FCJkuIC0i+obGqcbO
	 7OvOHWPMQnMZjgxSpTvz9GpcT8lIxlqTCu3IkBp//UIykDJthvfu3vp7XoLW9zb6gKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=uplnryl5xredbjr3iphuczyrtq.protonmail2 header.b=boTd0oDD;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59AC606A32D;
	Sat, 19 Dec 2026 02:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=uplnryl5xredbjr3iphuczyrtq.protonmail2 header.b=boTd0oDD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=uplnryl5xredbjr3iphuczyrtq.protonmail2; t=1797647752;
	x=1797906952; bh=PBQePlJe5TiWn2ddgriNd21wWAkMjpdOWMb1lsXvFgg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=boTd0oDD1kf3dqvgD0+BxtlScUigclSwZ2AMI7mijvuk984GShDxoJzgUls/kxIGW
	 QU9VIqIlZRA8YyXg4YTQTzw8/5JpQ2zEgh/IUkMb3k5nQtQ7QFFTETrVP+iLjEdaPv
	 9Z9Chwj4v/sSCexQHT6tW4fSmnvZZGohL+4GYZomiCxiA14JpUE4i4qIWSdbUZiAl/
	 F9eoC17XCmwzW6ltYD6Vql4avtXEal+V5n+fQDAaoW8TcSMISrlAYeYM7gvl2dBBUj
	 CJC1i4c1oSgw6AygpFHHuiOdzEcv0Uc58eHesnrlxsV413pOoVDexNpKsP+JsSH97I
	 k8+E3zLpF4bCw==
Date: Sat, 19 Dec 2026 02:35:45 +0000
To: Hidayath Khan <hidayath@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, Alexandra Winter <wintera@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org, Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets receive path with the socket lock
Message-ID: <20261219023536.3516158-1-hexlabsecurity@proton.me>
In-Reply-To: <bf23b643-2e46-4b19-9709-d6a4704ca060@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me> <b2b5d697-8f1b-43a1-9a10-fc68f361c885@linux.ibm.com> <bf23b643-2e46-4b19-9709-d6a4704ca060@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 011f437fb95cd2387596e2c29599b72c697a7f60
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 12:04:42 +0530, Hidayath Khan wrote:
> On 11/12/26 6:38 pm, Hidayath Khan wrote:
>> 8/10 - in iucv_sock_recv_skb(), when the state is IUCV_DISCONN but
>>     sk_receive_queue is not empty, please read what is queued before
>>     returning -ENOTCONN. Your mdelay test shows a call that returns
>>     -ENOTCONN while a byte is queued, and the next calls then return
>>     the byte and EOF - the reader should get the byte first.

Agreed, the reader should get the byte first. The check that fits there
is the one from your 4/10 point: whether an skb has come in since the
last look at the queue. By inspection, with a plain "queue not empty"
check, a blocking MSG_PEEK read would loop there forever, with the
socket owned, if the z/VM race below loses RCV_SHUTDOWN while the
queue holds only a zero-length skb that was already peeked.

> 4/10: I agree with Sashiko's MSG_PEEK report on this patch: the wait
> should end on a new skb, as in __skb_wait_for_more_packets(), not on
> a non-empty queue.

Agreed. 4/10 does not let skb_recv_datagram() wait, because that wait
sleeps with the socket lock held. __skb_try_recv_datagram() hands back
the tail of the queue as it found it, so 4/10's own wait can check
queue->prev against that, as __skb_wait_for_more_packets() does. By
inspection, on v5 only a z/VM socket can spin in 4/10's wait: a
peeked zero-length skb stays queued without RCV_SHUTDOWN only when
iucv_callback_shutdown() overwrites the bit, a race the v5 cover
letter lists as still open.

> 9/10: Please use the same pattern as TX_NOTIFY_DELAYED_OK:
>
>      if (atomic_dec_return(&iucv->pendings) <=3D 0)
>          iucv_sock_wake_msglim(sk);
>
> so a sender waiting on pendings is woken (Sashiko's report on this
> patch).

Agreed.

> On the Sashiko findings on the linux-s390 list, which I had missed:
> the v1 to v4 findings about stage 1 are fixed in v5. On v5, apart
> from the two above and the 8/10 one I already asked for in the
> review, the rest are annotations or performance points, or need a
> forged frame, so I would leave them out of stage 1.

Agreed, with one note. Sashiko's 8/10 point on a premature EOF needs no
forged frame, only the device going down or reporting a failed
transmit while afiucv_hs_callback_rx() queues a frame. By inspection,
net has the same race at the top of recvmsg(). On v5, the cause is
that afiucv_netdev_event() and afiucv_hs_callback_txnotify() write
sk_state with no socket lock. The v5 cover letter lists these writes as
still open. Also by inspection, the 10/10 races give a peer on the LAN
nothing it can't already do on net with a SYN|ACK, SYN|FIN, WIN or
data frame of its own.

pw-bot: cr

Thanks,
Bryam

