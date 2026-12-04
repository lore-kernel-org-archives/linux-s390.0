Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353336;
	b=X+g8xfPrZxGAxktSIjsS9Mjii12X2V/FF/2azrvYRNDmntWw02ra5gfMUX2hrh3vg5V5
	 p9daQggascDmKcqqWo/FFn2XfN/L2BWIGLEBMc6p07Ry+f0f4vYZ8cAL6H81xI1W5528r
	 JFrfcLN3mLda88hZXxiFwZojDCfqc+HYXvfLUvVKuAv0drsgb8REIXkYkUVU5ozzYqYIc
	 Jeaz8mvLIz9D2OIFAvZeaP6l3wFWmQAiBCo6u7BqG78vMjHhfUWAB/OFHHyYM0N9cNTEc
	 E1IMdYv728QG9zKleae/AjlIk5dHETyxn8hzaZhZdiKSHnWLS7ThX/xH3YsKBQt+Bqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lailLbcfKMeRBORSyO8NsHzqXBbZ/Nw4RPd62IMMKpk=;
	b=kuKfNbbs3/datAWsIN3MqhAqASz5vRkCjVGXHqA76ke714WWC97+jM/Hta3Qca8CIraE
	 sUsnLbZd08UXn05+xi/8TR3MRGDiB0y5Tsz0gWX/QyPdPhJkz+jQjMaaIQS4GxNvhoBa4
	 B9g1ry4/JMKnkxJlBcyMWmWW+3pUzEFU8TuYrbL+ECv/6TcpiANR9IehvOnqEtJqg6xlc
	 1OrPQ2aZobd/vC9FkoAd1ih0PHsfEOWWu1dfN3hxN9HuZ7EZBZe2s+LX2RR/HU3DgFKaX
	 tHo2h7CLhweK8RAx5a7UK8snvf5dmoGusIiS3GV3qTqCGoUWOrKNsrR+d1Qxp4ECTqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtVDdYrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B992606A322;
	Fri,  4 Dec 2026 03:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtVDdYrH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796353335;
	b=s0vh045YT/OVAL8ojlisQk2/Fymv8QLhZnKFj7Je53kk2PBEFPwSDNORfBbf0VmJX5bm
	 sTrIhjxjhhA5wjKzYiGlonUL0fUg2HGlCW0XLYTv6/T0cjzYUeCuotqQV2+RP+F47GSaG
	 ouNLRY8Qei1P7a78MrdKot3O2fw8J3yZ5HxhQOEy2AjJf18+jnL+tOG9Rn056iXslrj7m
	 8wVYHu8WzidKaVU4LXr1hWeFuxSeU621U2QgDoF+5kX7IyzIAYBsp8TONJ57flvaFbs3h
	 vBVaEY8KturGSyGTWOH9uMvqzwZ5EPJmb5j6Jpj5a8fxUM/lfe0NxMVf37mKnrLbEDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796353335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lailLbcfKMeRBORSyO8NsHzqXBbZ/Nw4RPd62IMMKpk=;
	b=Cbc3LLrZ8IvPO1s3+563VErmZH1UKGfIdngTyANLrTf8VFDtQQNixRNVG6KQb/rOYjzk
	 ze2tR3vgGFBOYE/442rO6i00UkBoeoafX2yA7x5np0uXytHMM1V7cuhrjgAjYHNIfPLW3
	 sSw1fJGxAo6dz4PekihwCZ9Owju9hGOrRwu3CaQBY4s2QWVNosNzyCXoLIw/S/cBC4+7K
	 9tPPUSjwE8I3zomVAZ8MIRPpIU6/nwF5Z+F6rs/O21ua539ib770QYzaqdKrnglejH9PK
	 uAiOae/lM2eyzX2MxOeBD+B3XSJyt5Q85JyktKU1alJhkH2XxYh7nO+GMG5LmzL1iKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF13C1F000CE;
	Fri,  4 Dec 2026 03:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353335;
	bh=lailLbcfKMeRBORSyO8NsHzqXBbZ/Nw4RPd62IMMKpk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TtVDdYrHG6I4kq5vhcBJdZ24FeiLKd4Fv4Sp6Uc6N3kAmBKRfmVWO7mHaTR1lgTsz
	 z9gGgOSFgHgm8FkqK+7cfBQTjSOqNgQl7vCy0C0KjxaffFzohv4fa0DTl5ZFA+tc/v
	 pbVay9IDyf/ZfJdNHE+iRwAMuQvJkRKsJbDeUML1FFNhjPUOY6zfqZ/wCfGikHWkBf
	 kBMfe+GUvXEnEJwW7upIXTfNfWy+nTl/aUnS+ei7yZa1HPqc77h+efdgBmmYa0liq+
	 bC4XGu9XPqIJu6f1HosCr7b6GMkUmWPkz1PcSEWWoRJTfs/zxvmB7vE7d2yb1QNldH
	 AJ3UicKJpfu+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CDD0422C7;
	Fri,  4 Dec 2026 03:02:14 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 22:02:13 -0500
Subject: [PATCH RFC net v5 01/10] net/iucv: record that a HiperSockets
 socket sent its SYN
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-b4-disp-8029c32d-v5-1-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
To: Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Alexandra Winter <wintera@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org, 
 Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796353333; l=9022;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=0TYUyBJNjMX57TtF2W+mfKFzJRTEbW98A/soDm0VqzU=;
 b=9Z4s4+U7z2Rn/7+SbQPoNJ/Jodj9vmD/3UFeqCcSRMCHEcn6F0QiBBNx/MqX8qadjk5BS31Hn
 k2qvd7BB2wBDl7+EW8+AKafiHFxPEBjXazbD61ygRFl6RGvraG6bhM9
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A HiperSockets socket is IUCV_BOUND from bind() until the SYN|ACK
arrives, with or without a SYN on its way, and nothing tells the two
apart:

- SO_MSGLIMIT is accepted after the SYN carried msglimit to the peer as
  the receive window, while recvmsg() counts the frames it reads against
  the new value. When the limit is lowered, a peer that keeps to its
  window has the socket closed on it once the receive buffer is full and
  frames wait in backlog_skb_q: WARN_ON(), -EFAULT, the rest of the
  stream lost. When it is raised far enough, no window update is sent
  and the peer's writer waits for one that only a data frame from us
  would carry.
- A later connect() sends another SYN: one restarted after a signal, or
  one that follows a non-blocking or timed-out connect(). The listener
  makes a second child with the same names.
- A SYN|ACK or SYN|FIN is accepted by a socket that sent no SYN.

Record that the SYN was handed to the device. From then on SO_MSGLIMIT
fails with -EINVAL, as on a connected socket, and connect() sends no
other SYN: it waits for the reply to the first, or fails with -EALREADY
if it names another peer. A SYN|ACK or SYN|FIN for a socket that sent no
SYN is dropped. A SYN that was not sent records nothing.

Fixes: 3881ac441f64 ("af_iucv: add HiperSockets transport")
Fixes: 800c5eb7b5eb ("af_iucv: change net_device handling for HS transport")
Suggested-by: Alexandra Winter <wintera@linux.ibm.com>
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v5 (Alexandra's review of v4 1/8, [8] in the cover letter):
- new patch in this place. v4 1/8 kept the window given to the peer in
  a field of its own. This one records only that the SYN left, as
  Alexandra proposed: once it has, SO_MSGLIMIT fails, connect() sends no
  other SYN, and a SYN|ACK or SYN|FIN for a socket that sent no SYN is
  dropped. The window field and its helper are gone. 28 lines added and
  3 removed, against 33 and 3
- a later connect() to the same peer waits for the reply to the first
  SYN. Alexandra preferred that to refusing it [9]
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-1-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-1-35677b68e697@proton.me/

It goes first because the backlog of 6/10 counts frames against
msglimit, which must then be the window the SYN gave.

Emulated setup, with the reply to the SYN held back in the adapter
where the case needs it:

- SO_MSGLIMIT 8 when the SYN goes out, lowered to 2, minimum SO_RCVBUF,
  the peer sends 8 frames. net reads 2, then takes the WARN_ON() in
  iucv_sock_recvmsg() and returns -EFAULT. With the patch setsockopt()
  fails with -EINVAL and all 8 are read.
- SO_MSGLIMIT 2 when the SYN goes out, raised to 8. On net the peer's
  writer stops after 2 frames. With the patch setsockopt() fails and
  all frames arrive.
- The same without a hold: a non-blocking connect() and SO_MSGLIMIT
  right after it, 20 times, with the adapter interruption delayed. net
  accepts the option with the SYN out in 20 of 20; with the series it
  fails in 20 of 20, in one of them with the reply already in. With no
  delay the reply is in before connect() returns and the option fails
  on both, as on a connected socket.
- A second connect() to the same peer before the reply. net sends a
  second SYN and the listener makes two children; with the patch one
  SYN and one child, and the non-blocking call returns -EAGAIN as on
  net.
- connect() interrupted by a signal and called again, connect()
  restarted by the kernel (SO_SNDTIMEO 0, SA_RESTART), and connect()
  called again after its timeout: two children on net in the first two
  and three in the last. With the patch one child in each, and the
  later call returns 0 when the SYN|ACK comes in.
- A second connect() that names another peer: net sends a SYN to each;
  with the patch it fails with -EALREADY, no SYN goes to the second
  peer and the first still connects.
- A forged SYN|ACK for a socket that only called bind(): net connects
  it and reads the byte sent after it; with the patch the frame is
  dropped and the socket stays IUCV_BOUND. A forged SYN|FIN: net leaves
  the socket in IUCV_DISCONN and listen() fails with -EINVAL; with the
  patch listen() works.
- connect() with the interface down: -ENETDOWN, nothing is recorded,
  and SO_MSGLIMIT is still accepted afterwards, as on net.

With the refusal instead of the wait (-EALREADY for any connect() once
the SYN is out): the call made again after -EINTR or after the timeout
returns -EALREADY and the socket connects later; with SO_SNDTIMEO 0 and
SA_RESTART the one connect() the caller made returns -EALREADY. One
child in each.

Six pieces of this patch were each taken out or changed in a kernel of
its own, once on top of the patch alone and once on top of the series:
twelve kernels, which the cover letter counts as 6. Each of the twelve
fails the case that covers its piece.

What this patch costs: a socket sends one SYN, so a socket whose SYN
got no reply cannot connect any more. With the first SYN dropped in the
adapter and SO_SNDTIMEO 300 ms, net connects on the second connect();
with the patch the second call times out as well, and a new socket
bound to the same name connects. 10/10 gives the retry back when the
device reports that the SYN had no peer. A SYN that was delivered and
not answered, or lost with no report, still needs a new socket.

Not closed by this patch alone: a reply that comes in while the transmit
of the SYN fails is still accepted until 6/10 serializes the two.
connect() still tests sk_state before lock_sock(). A socket that got
connected in between finds its SYN recorded and sends no other.
---
 include/net/iucv/af_iucv.h |  1 +
 net/iucv/af_iucv.c         | 30 +++++++++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/iucv/af_iucv.h b/include/net/iucv/af_iucv.h
index df85d19fbf84..ecddce19dcb2 100644
--- a/include/net/iucv/af_iucv.h
+++ b/include/net/iucv/af_iucv.h
@@ -130,6 +130,7 @@ struct iucv_sock {
 	u8			flags;
 	u16			msglimit;
 	u16			msglimit_peer;
+	bool			syn_sent;	/* HiperSockets: our SYN left */
 	atomic_t		skbs_in_xmit;
 	atomic_t		msg_sent;
 	atomic_t		msg_recv;
diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index ce13fe3c85b5..0c69fd661431 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -255,11 +255,17 @@ static int afiucv_hs_send(struct iucv_message *imsg, struct sock *sock,
 			phs_hdr->flags = phs_hdr->flags | AF_IUCV_FLAG_WIN;
 	}
 
+	/* Set before the transmit: the reply can be in before it returns */
+	if (flags == AF_IUCV_FLAG_SYN)
+		WRITE_ONCE(iucv->syn_sent, true);
+
 	atomic_inc(&iucv->skbs_in_xmit);
 	err = dev_queue_xmit(skb);
 	if (net_xmit_eval(err)) {
 		atomic_dec(&iucv->skbs_in_xmit);
 		atomic_add(confirm_recv, &iucv->msg_recv);
+		if (flags == AF_IUCV_FLAG_SYN)
+			WRITE_ONCE(iucv->syn_sent, false);
 	}
 	return net_xmit_eval(err);
 
@@ -770,6 +776,15 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 
 	lock_sock(sk);
 
+	/* A HiperSockets socket sends one SYN: wait for the reply to it */
+	if (iucv->syn_sent) {
+		err = 0;
+		if (memcmp(iucv->dst_user_id, sa->siucv_user_id, 8) ||
+		    memcmp(iucv->dst_name, sa->siucv_name, 8))
+			err = -EALREADY;
+		goto sent;
+	}
+
 	/* Set the destination information */
 	memcpy(iucv->dst_user_id, sa->siucv_user_id, 8);
 	memcpy(iucv->dst_name, sa->siucv_name, 8);
@@ -778,6 +793,7 @@ static int iucv_sock_connect(struct socket *sock, struct sockaddr_unsized *addr,
 		err = iucv_send_ctrl(sock->sk, AF_IUCV_FLAG_SYN);
 	else
 		err = afiucv_path_connect(sock, addr);
+sent:
 	if (err)
 		goto done;
 
@@ -1544,8 +1560,14 @@ static int iucv_sock_setsockopt(struct socket *sock, int level, int optname,
 		break;
 	case SO_MSGLIMIT:
 		switch (sk->sk_state) {
-		case IUCV_OPEN:
 		case IUCV_BOUND:
+			/* the SYN gave the peer msglimit as its window */
+			if (iucv->syn_sent) {
+				rc = -EINVAL;
+				break;
+			}
+			fallthrough;
+		case IUCV_OPEN:
 			if (val < 1 || val > U16_MAX)
 				rc = -EINVAL;
 			else
@@ -1947,7 +1969,8 @@ static int afiucv_hs_callback_synack(struct sock *sk, struct sk_buff *skb)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
 
-	if (!iucv || sk->sk_state != IUCV_BOUND) {
+	if (!iucv || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
@@ -1968,7 +1991,8 @@ static int afiucv_hs_callback_synfin(struct sock *sk, struct sk_buff *skb)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
 
-	if (!iucv || sk->sk_state != IUCV_BOUND) {
+	if (!iucv || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}

-- 
2.56.1


