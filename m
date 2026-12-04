Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353472;
	b=EzL/4zov7Ozb2u0jzkquVZQ7RXbm6FP5S9VQW6yOQqPBL4i409duy/h2+qlh81Ap8hSA
	 Toroze1mzYHLqP4WRoSF19jH6Pplbh48aLBDSRZCJ4FlT7Fzv4NVALV0lnTjrEGbmrqgY
	 4jqauxSneY6Lhi5KGZbP6axcIb8CD6XT+AX3Cksj2sL/cAgb7k3u7P3lCTsH8XG9JgQdF
	 SpTqnD238prT/N22LEjOyP5cWvzIedi/j+wuIernreHr+4vDw4R1c+SzQzKcv68WSqZdJ
	 p+EFMl/K4QF+n+VAmHzFYpoDs5cy4hXeJpgZrsWN+Xw72nNVUmYD3SaJMxvue4xiW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353472;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eZcvnGlgW3QFQbCoXeAjDAEZXlDTCSxMkcwl8DAImms=;
	b=n7pGDjo0woujD8ZC4PM+ig2npPEa31LoprKql5G93F9DxoFHIvX2nVBRFQ+Vb4AwRQne
	 53mzle2YDwuHMSPignPnlAcIlPZHg8jpeDJogG4JurPELe5E8UHUNiYDwSx9Bld5SCC7x
	 2UR2Oi46caiCT7KVPK2WcgCzcVOU+/PekIzMWAq2mXgmazk55v/OMEkG7sZmF4NBOwnV1
	 KN3OtF0m/YTAngT7A3Q8oUtyee9/DvE8c3FprQb6t3Awdf828gvq3pszXUoFUZmqEmjLv
	 NayDSjxUsqSdN51QNWxU66HXMAKz2g5YtX8GI4FWIhwV+XowqHbDaPju6NSOsdStAqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=OiTXfduT;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57788606A322;
	Fri,  4 Dec 2026 03:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57788606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=OiTXfduT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796353469; x=1796612669;
	bh=eZcvnGlgW3QFQbCoXeAjDAEZXlDTCSxMkcwl8DAImms=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OiTXfduTg96JaSdicg7DHFvLToqmvGqpMtRSYA4k8XD2wpG0lDkNh17MbSVMKlA2w
	 Y6hskFMCg2Yqz7CH9WhLcehPseF79+vo4w62ke4J/IPi7r9pUZlyNf0/SIBLbDdlx6
	 mRYHHSyGs1svyow0GJVNM4WIihFuG/WaDf8397Fgo6n2WW5oyEwx01WqbIK+h9mTj1
	 9nDhJG0q3A17Fp1dK/qyayST3Qy2mHyR96XEsKDI5ndx5J6XDyld0I7i9SrBruP6gM
	 x5HgGVga5FctHfZHfop0j3UFCmb7tW0Qyf/Y/Zs7zQCTjn4tYZYrSaVzpnRRWPVTqR
	 IJ4fCGLN+/Pig==
Date: Fri, 04 Dec 2026 03:04:22 +0000
To: Hidayath Khan <hidayath@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Jakub Kicinski <kuba@kernel.org>, Alexandra Winter <wintera@linux.ibm.com>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org
Subject: Re: [PATCH RFC net v4 0/8] net/iucv: serialize the HiperSockets receive path with the socket lock
Message-ID: <20261204030412.1230827-1-hexlabsecurity@proton.me>
In-Reply-To: <05057376-2f04-4643-b8f5-d33f6b273211@linux.ibm.com>
References: <20261114-b4-disp-fc0634a3-v4-0-f96c506447ce@proton.me> <38c4aaed-3cf6-43d7-a6b8-845f809a4ec6@linux.ibm.com> <da6ea2bb-7226-4b4c-81a4-88ffc3a98f91@linux.ibm.com> <05057376-2f04-4643-b8f5-d33f6b273211@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: fb655bd2b7d97b4d0fc776c726aeb6f52c4f50e7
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

On 30/11/26 2:04 pm, Hidayath Khan wrote:
> Here are the Stage 1 v4 patch series results from the z/VM machine.

Thanks for the run, and for the three 300 s runs of msglimit_bound.
v5 cites it: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-0-=
0bce531e20d0@proton.me/

> In afiucv_hs_backlog_rcv(), on a data, SHT or WIN frame dev stays NULL an=
d
> tracker is never set, and the netdev_put() at the end still runs. Harmles=
s,
> since netdev_put() tests dev first, but should it be under if (dev) rathe=
r
> than passing the address of an uninitialised local?

Yes. It is under if (dev) in v5.

> afiucv_hs_backlog_add() reads sk->sk_max_ack_backlog plainly in softirq,
> while iucv_sock_listen() writes it plainly under lock_sock().
[...]
> Should both be marked again?

Both are marked in v5: READ_ONCE() in afiucv_hs_backlog_add() and
WRITE_ONCE() in iucv_sock_listen(). The object code of the KCSAN
build changes with either one, and the object code of the KASAN build
changes with neither, so it is annotation only, as you say.

On 30/11/26 9:14 pm, Hidayath Khan wrote:
> The series should go to stable as a unit. Could you say in each
> changelog why the patch is needed in stable ? Is 5/8 included as a
> prerequisite ?

I added no sentence on stable to the changelogs in v5: all but 5/10 and
10/10 say what a user of a released kernel sees without the patch, and I
write the series for mainline. What goes to stable, and when, is yours
and the stable maintainers' call. 5/10 (v4's 5/8) is a prerequisite of
6/10 and nothing else: it moves code and changes no behaviour, and its
stable tag says so.

On 01/12/26 11:15 am, Hidayath Khan wrote:
> The msglimit_bound bracket, 1 lost in 6297 cycles, is from v1 of the
> series, not from net-next.

Noted. v5 does not use that number.

Thanks,
Bryam

