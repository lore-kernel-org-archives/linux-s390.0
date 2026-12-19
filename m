Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642606;
	b=XsnqjmVMVMIUfIyma/1TjNDVCQ3pWTBCQH7WFr9SAv1iahA38F4vP5DFISNtNDOl5uu/
	 ZttC73uICTXBg1wWoNTJt0aZVWNQk5AkufaKdxjsIhy3cUsZ/6ZC+W1nCoSFtQbuotkWZ
	 Azh3F1Jo3QV4U7CtIp3gvg095I17Qf97bzeYGAigjFFKKxyYGOHSfPyiW1rukT829lk4E
	 +nzPy7EOx3wpRKV7sLhqIZZA1998dtZkVw8PNKSTb7zhXxx/kQZXiqSNHTleYVNovgW1k
	 zFeaeCP0QVMqxaInLfRTcUjVPxxMsBr0p6O68F8BfEDWH1gjQiyne1OY7VbnnhpHYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642606;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gzaHx00piMDMH28SNWANdE0aGVgP+AMBbPTwAQ+hk6o=;
	b=jpXHhjICZqWhFW8g7DsHJoem8yRdeYFAo0KiHfYx9hNE3wTa5Mo2ocyG/F+hruxgLSLs
	 m8wdez2ZJ9VaDFc68s9Hi9IFnSAgJ1jpe5RKbBOuBJ59unxXi5ymAyiILACKjnSTW2On7
	 vq8UwbCkFvWy6J5fhgde1o61h49rq+4cMsvAX9P5r3vJ/rzwe8aYHyf1TFkYspdcrlIAK
	 6NLkl/qT7Xwlh2ZnIvfp8RvYCnlDsIvZeyr/m51KLtsTHF/uZnhHkYcl484mKQbrfkyWi
	 PJGkraL7r6y0y7iHGQ786mpIBstZnsGL7pyfjVljqiMwPkNsYMmD6w69SUDSPFazEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dvzeopmrzrbwthsuetxp35yv2e.protonmail2 header.b=odC5zQ+1;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3935F606A331;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3935F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dvzeopmrzrbwthsuetxp35yv2e.protonmail2 header.b=odC5zQ+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=dvzeopmrzrbwthsuetxp35yv2e.protonmail2; t=1797642601;
	x=1797901801; bh=gzaHx00piMDMH28SNWANdE0aGVgP+AMBbPTwAQ+hk6o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=odC5zQ+1rTKvaNIMYhtSl9Fk6X8BVGyUACC4iTcrN6ZXMU2iBVZSdxYU5emCJBGK3
	 jnLZdFaADwtvXDQXeX516fZuaW9oAnIWQpePFB43pkqU15kbl4wxfubq9p0zvEU3Ev
	 ipdDnFYuz+X4x/D1rnZpOiIP4kOJZ6ej70CrlXAZ+NZjTLiFaJrknat2I+2D9vZp7b
	 B5e/krQWCyqszDfVffDaCgg9s/YV87gv/jL64aTr8//POuiOwB5YtFh74K4Cx9Invy
	 WazHu7EHE8k+4DMMeDPA71dX3zE5wigcJE4+J3cdmeyJte9NgetlSFjuCvHcOK3pC2
	 jfHnIrNhN5BTA==
Date: Sat, 19 Dec 2026 01:09:57 +0000
To: netdev-bot+sashiko@kernel.org
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Eric Dumazet <edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>, Dust Li <dust.li@linux.alibaba.com>, Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, "D . Wythe" <alibuda@linux.alibaba.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, Sidraya Jayagond <sidraya@linux.ibm.com>, Ursula Braun <ubraun@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, Hidayath Khan <hidayath@linux.ibm.com>, Guangguan Wang <guangguan.wang@linux.alibaba.com>, Stefan Raspl <raspl@linux.ibm.com>, netdev@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>, linux-s390@vger.kernel.org
Subject: Re: [PATCH net] net/smc: bound the wire-controlled producer cursor to the RMB
Message-ID: <20261219010950.3461288-1-hexlabsecurity@proton.me>
In-Reply-To: <179729606110.3136.639712466620901973@kernel.org>
References: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me> <179729606110.3136.639712466620901973@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 423b88d7ee4958d39265bb20fc1a966d4f78cd6e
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

On Tue, 15 Dec 2026 00:54 +0000, netdev-bot+sashiko@kernel.org wrote:
> Both hunks bound prod.count, but prod.wrap still comes from the peer
> without a check. Can a peer that moves the wrap forward still make recv()
> and splice() read past the end of the RMB?

Yes. On SMC-D loopback with this patch, six CDC messages that move
only prod.wrap, with count 0, take bytes_to_rcv to 393024 for a
65504-byte RMB. recv() then copies a 327520-byte second chunk from the
start of the RMB, and KASAN reports a slab-use-after-free in
_copy_to_iter(). Unpatched gives the same numbers. On both, splice()
queues pipe buffers that reach past the RMB. SMC-R accepts a forward
wrap too (smc_cdc_cursor_to_host()); I haven't run the reads there.

> Could the wrap, diff_prod or bytes_to_rcv be bounded here as well?

Not the wrap alone. Any change of wrap, even one wrap ahead, makes
smc_curs_diff() return up to twice the RMB length. On SMC-D,
smcd_cdc_msg_to_host() also accepts a count that goes back, so a count
that moves back and forth inside one wrap can add the RMB length every
other message (by inspection). The bound belongs on bytes_to_rcv, or
on what the reader takes from it: 2/6 of v9 [1] does the latter, in
smc_rx_data_available(). The recv() read is an older bug: it goes back
to 952310ccf2d8 ("smc: receive data from RMBE"), before urgent data
support existed. Dust Li asked for this patch on its own [2], so I
left the diff as it was.

> If that belongs in a separate patch, could the commit message say that
> only the urgent-path index in smc_cdc_handle_urg_data_arrival() is fixed?
> It could also name the recv()/splice() over-read that is still reachable.

Yes, it should. v2 [3] has the same diff and keeps both Reviewed-by
tags. Its subject and message are narrowed to the urgent byte read,
and the message says that recv() and splice() can still read past the
RMB through bytes_to_rcv.

[1] https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-2-e5e8fa688177=
@proton.me/
[2] https://lore.kernel.org/all/axjXfPBLPy2U_grG@linux.alibaba.com/
[3] https://lore.kernel.org/all/20261218-b4-disp-04cf85a6-v2-1-95ccd669d291=
@proton.me/

Thanks,
Bryam

pw-bot: cr

