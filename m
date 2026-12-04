Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353337;
	b=JD0izlFvkfkLBARfi3rLxOaw4nf+8vsrsL4Zffy8nti/M0X1hFe2wrWy5aA/K/pP7/Nm
	 H+ttVwkkJkC36J4EPXnWYLSYIAECDlaWcq0JcmUPKxww1Dh8PJg5jFH+GXTINsSFYfGH7
	 586lFjIqVj4WWe8vFwHlnm8dPoJShJEGSmW1z7nGZutslmg3sFTSXj7oHbpaIT2zhM5Fw
	 FrUR3JF5iqvsGFRF3Zpzf0dIF4HcwTmaswkeIF1La8J051aofquU4YWOukvq2dyFvw74n
	 cTHFN7OvqrJty5GOcwN8o+QTQzmLabcUO30aMyYrQi2YZ1GUQMNbioCqFgayIKOPdiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353337;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09Fx983Vv/9Is50T2fWFDeXHj+s70/WvaAHDoU7azNE=;
	b=uvaDdMypXgzD1zQr40N5Hcc/DyF2Zdofx64l6iy44zZ0GVoKKYE6k7BwlJSXkg0Ew8eD
	 U9KcDZz5FUSn7Z/C/mhBtVwBtVvBxliy/qYwDITNKKgjBm3VvGO9Ut29CpaXKRGO0LjlN
	 0Lga9ekgSeKkR+Y+4CGp5q2TYLC2KOPT495etc1KsAeQZjI6IHVYNy54Fki1T4KU5tYI5
	 jVht9QKwZbdJ16xE0f9RfCK9XW7SUiT5Tq9U6kI9Qha9VknorFBJHz/ACoonFF2l+dWB9
	 Y7Vly6P9kdoNxOT8PTxwDssTDMMbJ6YW9q8sPplR2dCxeVM9VsUaz4sinsQpH50Ta5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grl+wyIU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44EF606A6A0;
	Fri,  4 Dec 2026 03:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grl+wyIU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796353337;
	b=lNwdor2yfT340SP2InDd2IEpAJs9hiTMp+EqX/rMNuRB+XTEhuvHcQ52kBaTo+69bgay
	 7C7pmuKBrnRSIuJ5ajujg1rkHCOEs3s9vI7m/kv3jqM6Ir5wOUcefA4Op4Es+SjdByVxk
	 4t+qWwh52mOhnE/MI4nT4lh8hBgs3CmSEKaqLtPBNUR7LGU6SNFFByKuvTz4MEGAdx1pS
	 pctNQ5wmGbSQYViNWdwg62BYnS4knIt1BvGU7kR2N15/VV96pDA2jpjunNXU6sXBaTX7E
	 bn0ysSHRp2p9pWucWmBelknuNxmxUUE6bAeZmvURKjQwmetBkC7Wymep7dppmek5Y9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796353337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09Fx983Vv/9Is50T2fWFDeXHj+s70/WvaAHDoU7azNE=;
	b=Lz3hjL8x6HzelkqtlkoquQ1xyGxKCOQ/6JkvhPp4Eiwusvu1oDLid8/3R2GheHGLXqqZ
	 +uf3qTqURC4OLjWDC/h8m8jgAkYkVb66letFSB8xmNdHSpuXiXp7CQFHHOEvN/TvHahT7
	 0cGDKQvJWYcjuA8XmV0/I851wq1hjZOwbqRnR9MbF9QJEVhO5tLHIYvuRAnsQa0WSF6cG
	 OmBBuXbBRGTFAP30/5PjsbAOCvbWOsmiFUQZix26w/J7DmmidUu9f9kOMOpPI5F42xTIw
	 5c80hUTTLYa7MoH2aVacO77j8xTWRBDnhtYPqUVkG1FYV38Y8smpAoMitrtoOBkxZcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 418811F00931;
	Fri,  4 Dec 2026 03:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353337;
	bh=09Fx983Vv/9Is50T2fWFDeXHj+s70/WvaAHDoU7azNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=grl+wyIUeDICKyvF2d3Ko5ACZKFDo/Iicf7eMe+2N27kT0V+qC/sMj5bgsB7R03Bz
	 Mgz7M+vQx9c+At41W2yvoJCU6BLTaHzEXXJB+e3civF7FaVXhmKUpSK+bQEMLk8bgr
	 kwyKB8o/eaA304N9empfWZW9rRoFGrdnLLix7i6AK/HEczwat/jrSv0Uzf6frLdfa9
	 +szPCnis0d5azENDxnRNUWOt4CU0c0d5Uvhz1n8FThO51XU2Zox2YoEZM0wZ2q7NyY
	 rWZm43efvtY4wjBmlPDyAYKVT788clUKT3UslBaiXRgqMfGFeXAcfpdMb+7Dwx2ynR
	 A2cWqoWWplatQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C29C54D8A4;
	Fri,  4 Dec 2026 03:02:14 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 22:02:16 -0500
Subject: [PATCH RFC net v5 04/10] net/iucv: run recvmsg() under the socket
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
Message-Id: <20261203-b4-disp-8029c32d-v5-4-0bce531e20d0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796353333; l=9544;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=hj9jzobQl4U2wuPWeI40bHUEvjoQAwhuN6ILC5Hvwtw=;
 b=uGmdhBaXptxofGZKI8WczGZvEnY9HuJQivAFXQaQDxhIoV21Sg/wWusFuqg84t1iKdoPaJbiY
 CqKjTYsoJJBA/clqZNIzhMpnQ0LtZl0uENuI5pXxwad9OrGW53Cn4IL
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

recvmsg() takes no socket lock, on either transport:

- Two threads reading one socket get its data out of order.
- A read that finds the peer's SHT sets RCV_SHUTDOWN with a plain
  read-modify-write of sk_shutdown, and can lose the SEND_SHUTDOWN that
  a shutdown(SHUT_WR) set meanwhile.
- A MSG_PEEK read leaves its skb on the receive queue and holds a
  reference to it. When a second reader consumes the skb meanwhile,
  that reference is the last one and skb_unref() frees nothing: the skb
  and its receive memory leak, and iucv_sock_destruct() warns.

All three need only a second thread at the wrong moment. No
memory-safety report is known from any of them.

Take lock_sock() in recvmsg(). It sleeps for data without the lock, in
sk_wait_event(), so a reader with nothing to read keeps no other call
on the socket waiting.

sendmsg() now waits for send memory without the socket lock as well:
recvmsg() needs that lock, and over z/VM the memory comes back only when
the peer reads, which may wait for our own reader. That wait is one more
point at which shutdown(SHUT_WR) can find the send memory used up:
iucv_send_ctrl() then has no room for the SHT and the peer reads no EOF,
as before this patch whenever the memory is used up when shutdown()
runs. The writer itself returns -EPIPE: iucv_send_ctrl() does not
clear SEND_SHUTDOWN, so the wait cannot miss it.

Fixes: eac3731bd04c ("[S390]: Add AF_IUCV socket support")
Suggested-by: Alexandra Winter <wintera@linux.ibm.com>
Link: https://lore.kernel.org/all/20260724222917.134769-1-hexlabsecurity@proton.me/
Cc: stable@vger.kernel.org # 6.18.x: aa5ec571b93f: net/iucv: Add lock nesting annotation in iucv_sock_close()
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v5: no change of its own. recvmsg() counts the frames it reads against
msglimit again, as on net: 1/10 has no field for the window.
v4: no code change, was 3/7. Two changes to the commit message, both
for what 2/10 does under this patch:
- the second item was the sk_shutdown bit lost around a window update.
  That is 2/10's now; what is left here is recvmsg()'s own write of
  RCV_SHUTDOWN
- the last paragraph says what the writer gets when shutdown(SHUT_WR)
  runs during its memory wait. v3's note had that wait missing the
  wake-up, by inspection (AI review of v3 3/7, link below)
v3: new as a patch of its own, the half of v2's lock patch that does
not touch the softirq side. Without 6/10 the softirq still changes
sk_state under a task that owns the socket, as on net.
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-4-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-3-35677b68e697@proton.me/
AI review of v3 3/7: https://lore.kernel.org/all/sashiko-outbox-210385@kernel.org/

In the emulated setup: two readers on one socket under MTTCG, three runs
of 838 messages each. On net, on the kernel with 1/10 and 2/10 and on
the one with 1/10 to 3/10, every run has reads that go backwards, 12 to
25 of them; on the one with 1/10 to 4/10 and with the series there are
none.

The second item of the commit message is by inspection. The test that
loses the bit on net (notes of 2/10) loses none with 2/10 or with the
series, and I have no test where the peer's SHT is read while
shutdown(SHUT_WR) runs.

Repro of the MSG_PEEK item: one process is parked in the copy of a
recv(MSG_PEEK), its buffer a userfaultfd page, and a second one reads
the same message. On net and on the kernels with 1/10, with 1/10 and
2/10 and with 1/10 to 3/10, the second read returns the byte while the
first is still parked; once both are back, the socket has receive memory
charged and nothing to read, and iucv_sock_destruct() takes its
WARN_ON() at close. From 4/10 on the second reader waits for the first,
then reads the byte, and nothing stays charged. With the two reads one
after the other every kernel is clean.

sendmsg()'s memory wait: with it left under the socket lock, a
non-blocking read is held up for as long as a writer waits for send
memory, 6209 ms in the test.

shutdown(SHUT_WR) during that wait: a writer blocks with the send memory
full and SO_SNDTIMEO 8 s, and shutdown(SHUT_WR) is called 200 ms later.
On net and on the kernels with 1/10, with 1/10 and 2/10 and with 1/10 to
3/10, the shutdown() waits for the socket lock until the writer's
timeout, 8022 to 8297 ms, and the writer returns -EAGAIN. With 1/10 to
4/10 and with the series, shutdown() returns at once and the writer
returns -EPIPE, 201 to 203 ms after it blocked. The case where the
wake-up could be missed is under 2/10.

The prerequisite on the stable line, aa5ec571b93f, brings
__iucv_sock_close(), which recvmsg() now calls with the lock held where
it used to close the socket on a peer that overran its window.

Hidayath's 19 KCSAN reports of recvmsg() against shutdown() on net-next
are what this patch should end; the READ_ONCE() in the receive wait
against shutdown()'s plain write stays reportable until 7/10.
---
 net/iucv/af_iucv.c | 94 ++++++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 78 insertions(+), 16 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index c955ecd0c522..9c4bac738e67 100644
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
@@ -1266,6 +1276,54 @@ static void iucv_process_message_q(struct sock *sk)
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
+ * Context: Process context, socket lock held; sleeps with it released.
+ * Return: the skb, or NULL with @err set. At RCV_SHUTDOWN the caller
+ * returns EOF whatever @err is.
+ */
+static struct sk_buff *iucv_sock_recv_skb(struct sock *sk, int flags, int *err)
+{
+	long timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
+	struct sk_buff_head *queue = &sk->sk_receive_queue;
+	DEFINE_WAIT_FUNC(wait, woken_wake_function);
+	struct sk_buff *skb;
+
+	for (;;) {
+		skb = skb_recv_datagram(sk, flags | MSG_DONTWAIT, err);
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
+			      !skb_queue_empty_lockless(queue) ||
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
@@ -1277,24 +1335,25 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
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
@@ -1343,8 +1402,9 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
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
 
@@ -1386,7 +1446,8 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 		copied = rlen;
 	if (flags & MSG_PEEK)
 		skb_unref(skb);
-
+unlock:
+	release_sock(sk);
 	return copied;
 
 err_out:
@@ -1394,7 +1455,8 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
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


