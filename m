Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439751;
	b=aOvOdzNZsBv0NKzRE6B0E2dEy6u4YIuOrQfK3ebSYLJ/4UE91CnBxfs3qicvnT6e1veC
	 Ays4UDihINrFwCBFem0+5lzN+78mi50UcDYpvk+yPtWiBUd3Q8wlqnMYsFVpi2PtHswO2
	 zjaUGAeYQve8lWY1UzM29rlw0ViDtvFkMGQKTAWHsmhd1Iy2hGhuNi36+1tb0/nztuqHu
	 NjpuQQ8OY8F/0ORv67dGXOEePUrQvGhUM2gTYlZz7oWVs15MEXzGKDizs/y52atUZkxnl
	 4lsN1G49XDaGVIiZXN284xEuyXfc05n6mXy1jE+IW4KNaiZA0hv02hZjE6obCmRmNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6aibro+WcQsqFuaPKM1D05711qQbuRVlBYgOBD5UTEE=;
	b=pjibuUdMWDEYMIVv8TzS05WiU/6ua18Z6VANSRuyofqmTZLgD2Db3/NwruWbpjdnc7zx
	 7ShM2Gs38MDWV/VLnZEyOWBSZRaGd2TkGmicHtXWeoE2L/HKowhybiNSMU4j/8pwMreu3
	 NIAWlcW9fjU4x/81YBn7T4A3pxjjsgU72YtLyeAwQjB3///k1zNUF4KfoCuLyULZdL89K
	 8QD8haFbl0CfpOkSZxMpV+s4f2VJ/HG1wi19fQMUKu6ddh61XumgtBrNctSqxqkVdERDi
	 kLa9oPGTOq/6nMf/wF+va1jPtit2gagN5Lkbq5FhXuqhPLmxBcbbC1Hx7meJQTCl6+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut2AGEXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22E9606A322
	for <linux-s390@vger.kernel.org>; Sat,  5 Dec 2026 03:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut2AGEXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2801F0092B;
	Sat,  5 Dec 2026 03:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439750;
	bh=6aibro+WcQsqFuaPKM1D05711qQbuRVlBYgOBD5UTEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ut2AGEXbuQwnHmKV4MWM3JqHYsA/KX9H5LgRdDlApv0WetbTczwbsTME0HQceOcnP
	 aNgtJd0t74UMvEBcpCCrgvkOZ9OrWNt6H+FvV2Hix6vcsNzL34DBztA9U9jNInI6WU
	 9Td7VyqwB1YSoMK8kbiwx7hViU5S02/Gq6C66xsl/Tb6qZD1dkOC2y8+mIKvp+JKp8
	 ZZ8ws+wxRCKv8ODoGoo4vfpnkxd3ioVl40gJu5H3wA5P8bj2irNYPmzZW9OOfe2gHv
	 Yb/tIh/nw0NhdtHHCsVdfHSy8Cijz5K2IWlXKVPOpnJLmZ+vjJ8Vrs6wJtPTKqPZ+e
	 iS+Soz9QFayyA==
Message-ID: <sashiko-outbox-250970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v5 09/10] net/iucv: decrement pendings when a
 pending frame's transmit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-9-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
 <20261203-b4-disp-8029c32d-v5-9-0bce531e20d0@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:02:30 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/iucv: unordered pendings decrement in
  afiucv_hs_callback_txnotify()
--

commit 5f88820cd61872c8205149c45a894e6649c07e63
Author: Bryam Vargas <hexlabsecurity@proton.me>

net/iucv: decrement pendings when a pending frame's transmit fails

This commit decrements iucv->pendings in afiucv_hs_callback_txnotify()
when HiperSockets reports TX_NOTIFY_DELAYED_UNREACHABLE or
TX_NOTIFY_DELAYED_GENERALERROR, so a failed pending SYN does not leave
pendings elevated across a subsequent connect().

> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index 8336f7056d49c..1f1f6f6986484 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -2725,6 +2725,11 @@ static void afiucv_hs_callback_txnotify(struct soc=
k *sk, enum iucv_tx_notify n)
>  		if (atomic_dec_return(&iucv->pendings) <=3D 0)
>  			iucv_sock_wake_msglim(sk);
>  		break;
> +	case TX_NOTIFY_DELAYED_UNREACHABLE:
> +	case TX_NOTIFY_DELAYED_GENERALERROR:
> +		/* counted when the device reported the frame as pending */
> +		atomic_dec(&iucv->pendings);
> +		fallthrough;
>  	default:
>  		atomic_dec(&iucv->skbs_in_xmit);
>  		if (sk->sk_state =3D=3D IUCV_CONNECTED) {

[Severity: Medium]
Can the unordered atomic_dec(&iucv->pendings) cause a missed wakeup in
sendmsg() or poll()?

atomic_dec() is unordered, and on s390x (default MARCH_Z196 and newer)
arch_atomic_dec() emits asi without bcr 14,0 serialization.  The
unlocked load of sk->sk_state in the fallthrough path can therefore
reorder before the store to iucv->pendings becomes visible.

If a socket in IUCV_BOUND with a pending SYN transitions to
IUCV_CONNECTED on a matching SYN|ACK while the delayed TX error
notification for that SYN runs on another CPU:

CPU0                                CPU1
----                                ----
afiucv_hs_synack()
  sk->sk_state =3D IUCV_CONNECTED
iucv_sock_sendmsg()
  iucv_sock_wait()
    prepare_to_wait()
                                    afiucv_hs_callback_txnotify()
                                      atomic_dec(&iucv->pendings)
                                      /* unordered vs later load */
                                      if (sk->sk_state =3D=3D IUCV_CONNECTE=
D)
                                      /* sees IUCV_BOUND, skips wake */
    iucv_below_msglim()
      atomic_read(&iucv->pendings)
      /* sees stale 1 */
    schedule()  <-- missed wakeup

With pendings now 0 and no further TX completion arriving, a sendmsg()
without SO_SNDTIMEO (or poll(EPOLLOUT)) stays blocked until interrupted
by a signal or peer disconnect.

Calling iucv_sock_wake_msglim(sk) when
atomic_dec_return(&iucv->pendings) <=3D 0 (matching TX_NOTIFY_DELAYED_OK),
or adding smp_mb() before reading sk->sk_state, closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-disp-80=
29c32d-v5-0-0bce531e20d0@proton.me?part=3D9
