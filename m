Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668280;
	b=njZ9s5cLh/pbhCtqKVNvlkMlrWW0/z80c2ABHi1qiFS8WCMMdl2WvXVigBUHMwFPulkT
	 oNCooDXZ6AHNxqypOGg4EhwGGSCBHCe6WtrKgeHuXUxdpIriNJShgtMIv0ZfqD22G99Wn
	 QnLK1kAN9yNzUSehSHxrvT1DBK4FN/78puzv9xJ7dhgpxpFMqAH+YuUCJQowsi17ZkLs+
	 aepa4WkOIh3W3HqgA4ToSaBd4+MuCfDv2tzrpBEQ/xQkL/EPx+qpYk4ExSD84OnMY1Efk
	 KYVU0uCrqM78Fx9TCO199Fp6ADIVwCX2Sy8pTrxNGAzwRahlyp+NsyKJciuwq/rfn3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RxU4kaIS1/lU3mXObZUQSH25VoXkVFd1CJAZWoCTsyY=;
	b=xCI5a3qIFZVAudyAvT2kMKFMHrRZ2dc2muyjDnRe14Bg6E9V88WfoyU83c/uUPRfOO0k
	 pi3xKpzTx6zQT1t/SGliluZsEXz/BR2RCKMGOb5iqQhQOfvTS5cy2QVpNX+GSm+1+Hjd6
	 ZUsxD0fgWalwDwjn44JIhRS5cSqzKF7RayjmXZNvU1kQwJg6YnrhhuwrkUnXxNXqJ9Z+H
	 2RRwXfeR8VjqwJz6dDaG9rqzBYwNCzJcuwlBddAF0MT6z69+3HdYTpq05DZfhbIYLof9r
	 6LypUsY2EXsMxaGIth/MvqOvKLLC5HNoQsWr4VU6uOmoZlei5cZFhOmju1ueEFQQHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Bl0cGp2w;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEEB606A32F
	for <linux-s390@vger.kernel.org>; Sat, 19 Dec 2026 08:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Bl0cGp2w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797668277; x=1797927477;
	bh=RxU4kaIS1/lU3mXObZUQSH25VoXkVFd1CJAZWoCTsyY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Bl0cGp2wQj5qkjhGzHMMLHnBydSv93Uw163m89VUlZF7cJj/4rZUjJWDeb/hPTeBo
	 VwjwUItecDSRfyWHeboq6HXbxfQDTgJROKnz6cMM0RReN0Lzq6wV9MESSxvKhcfg+w
	 huT6uqt9+ygfN/VQ+b4Nty1+3zDjSd8AHSbePdl9WadsEHePadrekyTrca08MqJXPJ
	 k0fyCL7gTlRJIybCXMHVraEh0LN5SQwC8eg5lkDvaastJEzoB2gl2RPyBDhQ/yfMcm
	 jv2JnrLrJZbzy2nTYmuSRsWz5MKn5PKfWQLSLCrW71XMgpFclUNw/4Go2atTj/ugij
	 xv3tzd4Ilb4bg==
Date: Sat, 19 Dec 2026 08:17:51 +0000
To: Jakub Kicinski <kuba@kernel.org>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Alexandra Winter <wintera@linux.ibm.com>, Thorsten Winkler <twinkler@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH net] net/iucv: reconcile the socket state when connect() severs the path
Message-ID: <20261219081747.3814417-1-hexlabsecurity@proton.me>
In-Reply-To: <20260820193752.1074271-2-kuba@kernel.org>
References: <20260815-b4-disp-e1faf4b7-v1-1-2a8a143a0055@proton.me> <20260820193752.1074271-2-kuba@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: d9521e21dd42ab90813708776a48078bb1f01837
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

Sorry for the slow reply.

On Thu, 20 Aug 2026 12:37:53 -0700 Jakub Kicinski wrote:
> [Severity: Critical]
> This isn't a bug introduced by this patch, but it should probably be
> fixed at the same time. Does the same CONNECTED-with-NULL-path state
> remain reachable from the HiperSockets receive path, so that the NULL
> dereference described in the changelog survives?

Not since commit 80230a18c164 ("net/iucv: filter frames in
afiucv_hs_rcv() by ingress device"), in net since 24 Aug. The lookup in
afiucv_hs_rcv() now skips any socket whose hs_dev is not the device the
frame came in on. hs_dev is set only by a bind() to a HiperSockets
device and for the child of a HiperSockets listener, so the lookup never
finds a classic socket. I ran this for a bound classic socket: on net, a
SYN|ACK aimed at it leaves it IUCV_BOUND. With that check taken out, the
same frame makes it IUCV_CONNECTED with no path. By inspection, a
HiperSockets socket never has iucv->path, and every dereference of
iucv->path is on an AF_IUCV_TRANS_IUCV branch or behind a NULL check.

> The changelog says:
>
>     The sever is a barrier against a later connack: iucv_path_sever()
>     clears the path from iucv_path_table[] under the lock the tasklet
>     holds across dispatch.
>
> Is that statement complete? It holds for the classic iucv tasklet,
> where iucv_tasklet_fn() holds iucv_table_lock across dispatch, but
> the HiperSockets callbacks run from the netdev RX softirq under
> bh_lock_sock() only, and are not excluded by iucv_table_lock.

On v1's base it was not. v2 [1] limits the sentence to the iucv
tasklet: once the sever has returned, the tasklet runs no callback for
the path. By inspection, with 80230a18c164 in, that tasklet is the only
thing left that can set IUCV_CONNECTED on a classic socket that called
connect().

> Would it make sense to also check iucv->transport (and iucv->hs_dev)
> in the afiucv_hs_rcv() socket lookup or in
> afiucv_hs_callback_synack(), and/or to have iucv_below_msglim() and
> iucv_sock_sendmsg() test iucv->path before dereferencing it?

The hs_dev check is the one 80230a18c164 added. I left the NULL checks
out of v2. With this patch, connect() no longer leaves a socket
IUCV_CONNECTED with a NULL path. By inspection, a reader can still see
IUCV_CONNECTED and a NULL path while a sever runs. One case is a poll()
on another thread during the sever in connect(). The other is sendmsg()
in the race Sashiko reported on v1: iucv_callback_connrej() severs and
frees the path under bh_lock_sock() while sendmsg() owns the socket. In
both, the reader can load the path before the sever clears it and use
it after the free, so a NULL check would narrow those windows but not
close them.

Since then I have run the race this patch fixes and the bound case on
s390x under QEMU TCG, with a model of the z/VM side of IUCV, two
emulated HiperSockets devices and test-only delays; not on z/VM or
hardware. Without the patch the socket ends IUCV_CONNECTED with no
path; with it, IUCV_DISCONN, even with the connack held in the
tasklet. Details are in the v2 notes [1].

[1] https://lore.kernel.org/all/20261219-b4-disp-2c508754-v2-1-7895d7e943a4=
@proton.me/

Thanks,
Bryam

