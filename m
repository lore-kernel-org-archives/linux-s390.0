Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755960;
	b=lAaZYENoOoI+vF1KrJVqIPLo+68ZXu2mcTj6ZSCs3lQjTW0dDW5ci8IlWf4AZzzbud03
	 O+Brf7lkNA6QLE4rG7NPBOFc4nOZNN2rNFnVrKJb6m4tEtERkE/ina24jvJL3Qtg4pwcr
	 nbD8WS9vC1oT+/VScgqe+PUEXAijS9AgSOFdgfD4fhUqMA6C3V+kTLSeEM4gOW1FYqCYv
	 zwG9JcwiDZB0R/2SOO4wKUXlNq2VXuf/XLzzq79hYrCvDbIamhN0L9+JhdlghzQGHi18C
	 lc9dJvCPbWtPtXC9ldqUkM3vq352RnCjfl2LEaMGcDn30lYaGzF8oU4mcDWZljw6fIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E4LIJ9QRskhq1q1O7boDzxpAETELmE26PtSupzb6OF4=;
	b=C7dgLOH8qElrV7ztIkscIu7PuiH6b+boitkVCuV5NjpGhwD+dHhlIKAvNyN741wV9MNt
	 yf6sZ95GFjVd8fR2dQ9aSZDy5R7u13ti1NUmS+vu5PcZc/vxCwiHeVeUqBY//6x8jr1Jw
	 VhWCwxSRK6R4mbSZmdJT+9TXHYzHEwhoBG70RbzQbm1hE2Zlf98DoUHF648bWso7i1ipA
	 CHAjPCLm6wlTHPHtTkpRYygRKK9L/uhNxk8c3kry/Dqp8qvvh9huG21M/FAA2uyurQi8g
	 yXN0uXDV931tO6A/mzE6+cDdEDVcUX08nCGRnoLVtqypWjzu+CetxnljwHxWQCf6cpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtofRGFS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1780606A698;
	Sun, 20 Dec 2026 08:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtofRGFS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755960;
	b=NAUxhIB0APzKau2SMktPyRWVhIaFQDqOEBie4+FYQYjO4Ka1W1YhJocoyYlPU4x2HlC0
	 J9+aAzuvQYL9jrtj5trFfatC7gqLXGm79OWvNv67NX9Nt/POmGBrDFFKJUv2iIePtA3CK
	 qHljSbG46a4CM0ErDPhVH70hPaUz+1znMoaJLgrkxdk9fU+JWndFbf9LjCo6apqBBbLH0
	 WLqAwKTzSaRhDqS6jWBaoXRs+IXz8DFJMOjWqsTr0tr1jt9e6xuYABNm81iCCLPFxDZYX
	 WsZ3ujNcUDnj78y5VGZZhl0mB5YL2MiGk07KHBaszRMObKJa/J7Uwc/94n8kaFoaZ3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E4LIJ9QRskhq1q1O7boDzxpAETELmE26PtSupzb6OF4=;
	b=V1yYQsxbSClM1RoGaHWXH3T4J9BeQ70QPA2HLnTxDhEDOcDaM8Rxc1yOrGESw6USCpy7
	 JgVExY3xYu57cOE+NELgtX+C/0QH8UBPUXKiId9zvMaIAR4kYXKF6SzHc76FgcsyOMkkh
	 7skb6HGJKlGGjGbz8qijgdwlYzMoZVUOGFfnPfKf66ZwfgYeMhMThQL/CGJS1O0L13e64
	 DV1PzSwmhSQNTd+pZHg8TCQBMUO7y9pOHlSklnOCrPEswiLNAjrlhzFSNYi/qmzTSDmUv
	 L6Zbh4EXuo1KbpNBScDVhRST2X2c/pTiP/O/rKc4iJPVkZaqVmhyNT/R7SpxoVZvo5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B975C1F000DD;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755960;
	bh=E4LIJ9QRskhq1q1O7boDzxpAETELmE26PtSupzb6OF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mtofRGFSpUwPxHk4IZYxGcYeKQSltUHcBKhIhoGpVGRBzNBTDFDMFQqDZCOjdL40j
	 ANcv+yNFX4S8sg9CnPHBVEseEVxxUACu8lonfdatT41YKtzrzhsijeU5ujdp9aPqZo
	 KL6yOXI2PQa1dXRTiErhJJRrDubwjj3yptnUc9QP8lGa0lsD6uSbPwjrcEPmsUGVg+
	 kTbmg5ZAJkD6XSaPWrUsuSWNyeP4IfVr78rvgtU2GYITNqLsRc6UTfkCrcXuFE0lBl
	 R0yj3CTc8rJWbZePN+ZsbmKEhUO+YHJ9wUXcExkFFIiHQxxW+1F2emnBNBwMbdk+T3
	 1mzsmTGTND+gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 455F155BCE;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:19 -0500
Subject: [PATCH RFC net v6 04/10] net/iucv: run recvmsg() under the socket
 lock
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-4-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
To: Willem de Bruijn <willemb@google.com>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Alexandra Winter <wintera@linux.ibm.com>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, 
 Thorsten Winkler <twinkler@linux.ibm.com>, Simon Horman <horms@kernel.org>, 
 linux-s390@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=9549;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=04uejfwkPKg7Vi+epUGJaP/564cbUg6iqcgnWs5DuT4=;
 b=Sybdp8UIlMwaabfD6ul2WcuOONibJWnDk+wOcj86VtiAUEoEyYjo12hd1MfFhqNSEXxpcfgoF
 eSwJyDQEFFoCK1YVvlvG5dPzP4yDYJrnwLH7d5dEqpFJUiDJh64ibbQ
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

recvmsg() takes no socket lock, on either transport. Two threads that
read one socket get its data out of order. A read that finds the peer's
SHT sets RCV_SHUTDOWN with a plain read-modify-write and can lose the
SEND_SHUTDOWN of a concurrent shutdown(SHUT_WR). And when another reader
consumes an skb that a MSG_PEEK read still holds, that read's reference
is the last one: skb_unref() frees nothing, so the skb and its receive
memory leak and iucv_sock_destruct() warns. No memory-safety report is
known from any of them.

Take lock_sock() in recvmsg(). Wait for data in sk_wait_event(), which
drops the lock while it sleeps. As __skb_wait_for_more_packets() does,
end the wait on an skb that the last look at the queue did not see.
Let sendmsg() wait for send memory without the lock too: over z/VM that
memory comes back only when the peer reads, which may wait for our own
reader. That wait is one more point at which shutdown(SHUT_WR) can find
the memory used up: the writer returns -EPIPE, but no SHT goes out and
the peer reads no EOF, as on net when shutdown() finds it used up.

Fixes: eac3731bd04c ("[S390]: Add AF_IUCV socket support")
Suggested-by: Alexandra Winter <wintera@linux.ibm.com>
Link: https://lore.kernel.org/all/20260724222917.134769-1-hexlabsecurity@proton.me/
Cc: stable@vger.kernel.org # 6.18.x: aa5ec571b93f: net/iucv: Add lock nesting annotation in iucv_sock_close()
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6:
- the receive wait ends on an skb that its last look at the queue did
  not see, as __skb_wait_for_more_packets() does, and no longer on a
  non-empty queue. Hidayath asked for this [4] after the AI review of
  v5. In v5, a blocking MSG_PEEK read looped in the wait without
  sleeping until a signal came, when its queue held only a zero-length
  skb it had already peeked and RCV_SHUTDOWN was lost
- the commit message says so in one sentence, and is shorter: one
  remark on the three bugs, one on the reader's wait and the reason for
  the writer's -EPIPE are now below
- Hidayath's Tested-by is not carried, since the code changed
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-4-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-4-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-3-35677b68e697@proton.me/
AI review of v5 4/10: https://lore.kernel.org/all/sashiko-outbox-250965@kernel.org/

The change was tested on the emulated setup in the cover letter. A
MSG_PEEK read returns the zero-length skb of the peer's SHT, and a
second MSG_PEEK read follows with SO_RCVTIMEO 300 ms and RCV_SHUTDOWN
not set. Over z/VM the bit is lost for real: iucv_callback_shutdown()
overwrites it in the z/VM race under "Still open" in the cover letter.
Delays added to recvmsg() and to the callback hold that race open. On
HiperSockets nothing in the series loses the bit (by inspection), so a
test kernel does not set it there. On both transports v5 spins until a
signal ends the call, while net and v6 sleep and return -EAGAIN at the
timeout. v6 with the old test of a non-empty queue spins again. When
the first read does set the bit, the second returns 0 at once on every
kernel.

The rest of the patch is unchanged from v5, and v5's notes (link above)
have its tests: two readers on one socket, the MSG_PEEK leak, a reader
held up by a writer, and shutdown(SHUT_WR) during the writer's wait. v6
gives v5's result in v5's default, z/VM and opt-in tests (cover letter).
Hidayath's runs of v5 were HiperSockets only [3]. This patch changes
code that the z/VM transport shares, and on that transport it has not
run on hardware.

Moved here from the commit message, both by inspection, not tested
for v6: all three bugs need only a second thread at the wrong moment. A
reader asleep in sk_wait_event() keeps no other call on the socket
waiting, since the wait drops the lock.

The cost to shutdown(SHUT_WR) that the commit message names, and the
writer's -EPIPE, are by inspection too, not tested for v6:
iucv_send_ctrl() finds no room for the SHT (cover letter, "Not in v6").
Since 2/10, nothing clears SEND_SHUTDOWN, so the writer's wait cannot
miss the bit. v5's notes have a test of the writer's -EPIPE there, on
v5.

Not tested for v6: what this patch changes when the peer sends past
the message limit. recvmsg()'s WARN_ON() and -EFAULT now run under the
socket lock, and the socket is closed with __iucv_sock_close().

The prerequisite on the stable line, aa5ec571b93f, brings in
__iucv_sock_close(). recvmsg() now calls it, with the lock held, at the
point where it used to close the socket on a peer that overran its
window.

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 101 ++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 85 insertions(+), 16 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index c955ecd0c522..9a98d032e46c 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -1039,7 +1039,17 @@ static int iucv_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 		}
 	}
 	skb = sock_alloc_send_pskb(sk, headroom + linear, len - linear,
-				   noblock, &err, 0);
+				   1, &err, 0);
+	if (!skb && err == -EAGAIN && !noblock) {
+		/* Wait without the socket lock: recvmsg() takes it, and over
+		 * z/VM the memory comes back only when the peer reads, which
+		 * may wait for our own reader.
+		 */
+		release_sock(sk);
+		skb = sock_alloc_send_pskb(sk, headroom + linear,
+					   len - linear, 0, &err, 0);
+		lock_sock(sk);
+	}
 	if (!skb)
 		goto out;
 	if (headroom)
@@ -1266,6 +1276,61 @@ static void iucv_process_message_q(struct sock *sk)
 	}
 }
 
+/**
+ * iucv_sock_recv_skb() - get the next skb for recvmsg(), waiting for one
+ * @sk:		the socket, locked by the caller
+ * @flags:	recvmsg() flags; MSG_PEEK leaves the skb queued and returns
+ *		it with a reference
+ * @err:	set when no skb is returned
+ *
+ * skb_recv_datagram() would sleep with the socket lock held. This sleeps in
+ * sk_wait_event(), which drops it.
+ *
+ * As in __skb_wait_for_more_packets(), the wait ends on an skb that the
+ * last look at the queue did not see: a MSG_PEEK read skips a zero-length
+ * skb that it has peeked, and that skb stays queued.
+ *
+ * Context: Process context, socket lock held; sleeps with it released.
+ * Return: the skb, or NULL with @err set. At RCV_SHUTDOWN the caller
+ * returns EOF whatever @err is.
+ */
+static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, int *err)
+{
+	long timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
+	struct sk_buff_head *queue = &sk->sk_receive_queue;
+	DEFINE_WAIT_FUNC(wait, woken_wake_function);
+	struct sk_buff *skb, *last;
+	int off;
+
+	for (;;) {
+		off = 0;
+		skb = __skb_try_recv_datagram(sk, queue, flags | MSG_DONTWAIT,
+					      &off, err, &last);
+		if (skb || *err != -EAGAIN)
+			break;
+		if (sk->sk_shutdown & RCV_SHUTDOWN)
+			break;
+		if (!timeo)
+			break;
+		if (sk->sk_state != IUCV_CONNECTED) {
+			*err = -ENOTCONN;
+			break;
+		}
+		if (signal_pending(current)) {
+			*err = sock_intr_errno(timeo);
+			break;
+		}
+		add_wait_queue(sk_sleep(sk), &wait);
+		sk_wait_event(sk, &timeo,
+			      READ_ONCE(queue->prev) != last ||
+			      READ_ONCE(sk->sk_err) ||
+			      (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) ||
+			      sk->sk_state != IUCV_CONNECTED, &wait);
+		remove_wait_queue(sk_sleep(sk), &wait);
+	}
+	return skb;
+}
+
 static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 			     size_t len, int flags)
 {
@@ -1277,24 +1342,25 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	int err = 0;
 	u32 offset;
 
+	lock_sock(sk);
 	if ((sk->sk_state == IUCV_DISCONN) &&
 	    skb_queue_empty(&iucv->backlog_skb_q) &&
 	    skb_queue_empty(&sk->sk_receive_queue) &&
-	    list_empty(&iucv->message_q.list))
-		return 0;
+	    list_empty(&iucv->message_q.list)) {
+		copied = 0;
+		goto unlock;
+	}
 
-	if (flags & (MSG_OOB))
-		return -EOPNOTSUPP;
+	if (flags & (MSG_OOB)) {
+		err = -EOPNOTSUPP;
+		goto err_unlock;
+	}
 
-	/* receive/dequeue next skb:
-	 * the function understands MSG_PEEK and, thus, does not dequeue skb
-	 * only refcount is increased.
-	 */
-	skb = skb_recv_datagram(sk, flags, &err);
+	skb = iucv_sock_recv_skb(sk, flags, &err);
 	if (!skb) {
 		if (sk->sk_shutdown & RCV_SHUTDOWN)
-			return 0;
-		return err;
+			err = 0;
+		goto err_unlock;
 	}
 
 	offset = IUCV_SKB_CB(skb)->offset;
@@ -1343,8 +1409,9 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 			atomic_inc(&iucv->msg_recv);
 			if (atomic_read(&iucv->msg_recv) > iucv->msglimit) {
 				WARN_ON(1);
-				iucv_sock_close(sk);
-				return -EFAULT;
+				__iucv_sock_close(sk);
+				err = -EFAULT;
+				goto err_unlock;
 			}
 		}
 
@@ -1386,7 +1453,8 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 		copied = rlen;
 	if (flags & MSG_PEEK)
 		skb_unref(skb);
-
+unlock:
+	release_sock(sk);
 	return copied;
 
 err_out:
@@ -1394,7 +1462,8 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 		skb_queue_head(&sk->sk_receive_queue, skb);
 	else
 		skb_unref(skb);
-
+err_unlock:
+	release_sock(sk);
 	return err;
 }
 

-- 
2.56.1


