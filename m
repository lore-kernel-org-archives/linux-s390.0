Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842375;
	b=iHFtfztbXO1VNX+Ab+2Urc2py/jZZxoctlWbnppUzaD2Rrdr+MHvbB/8HSVPe8EhTpSE
	 xi07PTK9QOdy4ZjUAQLnNENo7aFDwE2Vn0PxwecvLaLq3+BTkqE4jtywdXP/sQCV6imD7
	 SRrQU3BvbbwsRQWmVB9J6O6/GaixZrfE4XZQ/7evF4m+8fkuQsEEXLi7q5sy5q3WRMydp
	 KzqvTXF+VAAVLv5WnR1ICI9hog6175v2yuJk3df3JwZK+F68LaO9lzmBw9Sb+VUUx2HZ+
	 tBKsgmp433rIad502oCRRykCAYibZufm/H5tHhAucqH3/NuqWslfR25nDpnXgvFf58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=54UYJ0DWDv1xU1aUitoUaWxQ2KjoiFio7ezlNQmKiEY=;
	b=LMDQazSd6a2uo0MXYf+WVwG8WsOYmNsXzewVwOHHQLQ+ef8/SZINPE69rA7kdufRrC6J
	 yLc4TrWXGfm26HqE1SDfI/ek9Qx9vWFU/AhigsfgmbrUf1TV/V1FWrQ1qNs7nnNhWRq0Y
	 UMM6cAWCB8Lho7fELOjmv+2989ZpMo2QNkeISYIGCdVMzSU+eTlnTdcjleqfG0sOWPziV
	 qMtD8X59qc3FBcVmvS70IRLGRdrl9vLggJx8AlBkPV9x0na+qwDRBjfA2JOV5Ps1phqdc
	 T8S2uT+bgnDxTZSrra0vga1PgaDEZr5cE7DNZLNECCufi4Yg78YpRPmWZj9E+ioDj1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT+g5oFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CE1606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 08:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT+g5oFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477A31F000D9;
	Mon, 21 Dec 2026 08:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842374;
	bh=54UYJ0DWDv1xU1aUitoUaWxQ2KjoiFio7ezlNQmKiEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cT+g5oFTHaekHmL7Pp9wKrsFRPNBaG7ikjjXRRxYyimsxopYw07Fwzf/2+JYx2TP/
	 Nb8ffls7u+ZClhr2pDwGStJyLZiUhApzkKeBGtZR3T7G7QPo1lQZ1fSxFjqwW5f+JX
	 dI+eNs4GCV8jxawV0catWcXgpN+0ZYrl9Rg+MBVsXFVAtPNsLdgAVrAPUJjOPXkDDv
	 LBq7HIPeQnovo8CaFDoGmresSVUcGHcHk82CX7GEFOvhtIEmKrUzhATfQ6Krqq0Yeb
	 7vgvq7J+wsRxIJd6WNb7Se9j3vipU1Wp4FHnEa3gFz8q4kh0HV9GJi6i43qwXi99EN
	 FFoTKSLjcq7DQ==
Message-ID: <sashiko-outbox-281237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v6 06/10] net/iucv: serialize HiperSockets
 receive with the socket lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-6-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
 <20261220-b4-disp-d4e86ca3-v6-6-fdf21043a3b3@proton.me>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/iucv: unconditional spin_lock_bh() in
  afiucv_hs_apply_now()
--

commit 6ce2b78c56931385e245fde2f96f4fa3f5f00ce9
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: serialize HiperSockets receive with the socket lock

This commit serializes HiperSockets receive handling with the socket lock
by checking sock_owned_by_user() in afiucv_hs_rcv(), recording control
frames in hs_pending, and queuing SYNs or deferred data frames on the
socket backlog. Recorded control frames are applied from proto->release_cb
and from wait conditions in connect() and sendmsg().

Link: https://lore.kernel.org/all/20260724222917.134769-1-hexlabsecurity@pr=
oton.me/

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 541a1a4b94b35..b21b5c8b4ffc2 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c

[ ... ]

> +static void afiucv_hs_apply_now(struct sock *sk, u8 mask)
> +{
> +	spin_lock_bh(&sk->sk_lock.slock);
> +	afiucv_hs_apply(sk, mask);
> +	spin_unlock_bh(&sk->sk_lock.slock);
> +}

[Severity: Medium]
Can afiucv_hs_apply_now() avoid taking sk->sk_lock.slock when no matching
bit is set in hs_pending?

iucv_sock_sendmsg() calls iucv_sock_send_ready() via iucv_sock_wait() on
every HiperSockets send, and twice back-to-back before sleeping when the
peer window is full.  afiucv_hs_backlog_rcv() also calls
afiucv_hs_apply_now(sk, AF_IUCV_PEND_SYNREPLY) for every skb drained in
__release_sock(), including backlogged SYNs on listeners where
AF_IUCV_PEND_SYNREPLY is never set.

In steady-state connected transmission hs_pending is 0, so this adds an
unconditional spin_lock_bh()/spin_unlock_bh() round-trip to the TX hot path
and contends directly with concurrent softirq bh_lock_sock(sk) on
full-duplex connections.

An unlocked early return when !(READ_ONCE(iucv_sk(sk)->hs_pending) & mask),
paired with WRITE_ONCE() updates to hs_pending in afiucv_hs_record() and
afiucv_hs_apply(), would skip the lock whenever nothing matching is
pending.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-b4-disp-d4=
e86ca3-v6-0-fdf21043a3b3@proton.me?part=3D6
