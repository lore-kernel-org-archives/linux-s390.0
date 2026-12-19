Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668247;
	b=vOZk/BJnhMetoyT3tQdGswLnaLwIFNcLYZyE0u3ZBtLydSd+KMrGSS/46khO4TN3EO6L
	 i19Xts9e7rfTUsk9COqwSbJBP5omTRQdtui5Ex/RqX3sRd5NPZk0EzK9twjq/dqkuaas6
	 7vN0vAQo8YgU+S1tIxDHU8DSQbtVXQgDrJRw4LfJqXG1pQytxuF7IVRjxxUC2HWm4QHD7
	 11b0LOdzBMfriNJqwkabiGalgjqhI8rVLCqOwpb2eP9DYe42QnRF1L9/DhDt3zAWNBxjY
	 7VLj1wzfiHc3kZZ5PSPi+R8t13oeDZ/g9KD6XuXB7o/Bre0AuwkHpjVgmk//Rfttv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668247;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0Kb2YHZZpYT/5WVCwfnIK7n3FCb52BFxm9feu7UOb/0=;
	b=rP0xCWz/ZRSBPoFlpPERaIbppJROyXtwYTAwQhAmhWqyEaWsfb6uwPXqLDivuhLnW9H5
	 PVXuqgyQmCLI0L/tbje4cMu0+Ii+AYsQWicVaiGaRoZZi0KV7/96nyhMNne+Gj7PLoNXh
	 y15FZqJ80tTjp4YethKCX4CLCbiFygnlmu0xlmfiBiihzdgtjoJgUqF207w00Lt5iy3vB
	 VFXePjhtp4xF+5TDx0uRSB62GijIqm+a6H/2n+sIfRDYc3y5Ebv+j5NcWWH5DbUQOCQ8a
	 gF/ePAZcomoQUmaInWbr3NaWHNQ3Ei/dCZ1PWtpSuCYZ2buLaB1qqrFk1ehfG1NOMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6dmwpo74inh3boejyj3hkgadjm.protonmail2 header.b=Dre7xzz2;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353C9606A32F;
	Sat, 19 Dec 2026 08:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6dmwpo74inh3boejyj3hkgadjm.protonmail2 header.b=Dre7xzz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=6dmwpo74inh3boejyj3hkgadjm.protonmail2; t=1797668243;
	x=1797927443; bh=0Kb2YHZZpYT/5WVCwfnIK7n3FCb52BFxm9feu7UOb/0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Dre7xzz2Jr7xnMYvHVM4RxiYl/DnNgwtGz/Q2f/GXakW12nMx+4Opfxf9Fh9vpkLf
	 hdstwIK66ptU2dQ4P9JEi0B59q/pYa3ITVbBhR0CoufCBcD3UGHZmn6C97/ct7HO0j
	 m5YZnFlEWbhSJpOnezKiU61cPYXb/u4x/qds0rMMfobMtqNK/6rKnM3IcCcBnhnAgP
	 J6uR0SHGHquhE3UCb07lVOXbEEUXDiUQ67FdDbXf+JJ7XehYUcC9F6FSGPZkfhl6ln
	 VC7FiAnxzqKJwYsVueIiWCIaGVCdmnCN01VSDZadW6Y8J7R7d6Q6XoSBggXrPlzmeZ
	 irB/rtPyEiovQ==
Date: Sat, 19 Dec 2026 08:17:17 +0000
To: Alexandra Winter <wintera@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-s390@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2 1/2] net/iucv: clear hs_dev before dropping its reference
Message-ID: <20261219081707.3814233-1-hexlabsecurity@proton.me>
In-Reply-To: <307b169a-6ac8-4ae3-aded-b40a86608d01@linux.ibm.com>
References: <20261028-b4-disp-dd3e4ebb-v2-0-3747658d59bd@proton.me> <20261028-b4-disp-dd3e4ebb-v2-1-3747658d59bd@proton.me> <307b169a-6ac8-4ae3-aded-b40a86608d01@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: b53ba2b9958bbabe32f0edb2be47a69d43d435c4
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

Alexandra,

On Wed, 4 Nov 2026 17:14:40 +0100, Alexandra Winter wrote:
> On 29.10.26 05:46, Bryam Vargas via B4 Relay wrote:
>> iucv_sock_close() drops the socket's reference on its HiperSockets
>> device and only then clears iucv->hs_dev,
[...]
> Could you add an excerpt of the KCSAN report to the commit message?

Hidayath's mails give the function pair and a count (22 reports in
the v4 run [1]), not the raw lines. All my numbers are from QEMU TCG
with an emulated HiperSockets adapter, not from hardware. This report
showed up in one of the 27 boots of my KCSAN run, on a kernel with two
patches of the locking series that touch neither function:

  BUG: KCSAN: data-race in __iucv_sock_close / afiucv_hs_rcv

  write to 0x... of 8 bytes by task 1 on cpu 0:
   __iucv_sock_close+0x2cc/0x520
   iucv_sock_release+0x4e/0xd0
   __sock_release+0x74/0x140

  read to 0x... of 8 bytes by interrupt on cpu 1:
   afiucv_hs_rcv+0x2ba/0x6f0
   __netif_receive_skb_list_core+0x43c/0x460
   netif_receive_skb_list_internal+0x4fa/0x6e0

> Would it be a simpler alternative to clear iucv->hs_dev  in
> iucv_sock_kill after iucv_sock_unlink? then it also would help for the
> afiucv_netdev_event() issue (read still needs to be put under lock).

I ran your form (dev_put() moved with the clear) against my reorder
on net at 9287b6bb221d, each with 2/2, KASAN and lockdep on, with
test-only delays that hold one side:

- A lookup in afiucv_hs_rcv() that has matched the socket: with your
  form the reference goes after the lookup ends; with my reorder, as
  on net, it goes while the lookup still runs.
- afiucv_netdev_event(), held before its FIN: if a read over the
  window closes the socket meanwhile, the FIN finds hs_dev set with
  your form, NULL with mine, and gets -ECONNRESET with both. If the
  socket is released meanwhile, KASAN reports "slab-use-after-free in
  iucv_send_ctrl" from afiucv_netdev_event(), on net and with both
  forms, in all six boots. On RFC v5 the FIN after the read's close
  still runs: -ENODEV, or with your form a second FIN. So yes, the
  walk needs the lock, as in Nagamani's two-pass patch (by
  inspection).
- An orphan (the child of a SYN that arrives while the listener
  closes) holds, on net, the listener's device (by inspection) or
  nothing: in my run it copied hs_dev after close() had cleared it,
  held nothing, and an unregister finished in about 60 ms. With my
  1/2 and with your form it held the device, and the unregister had
  not finished after 25 s.
- The cost of your form: once recvmsg() has closed a socket over the
  window, an unregister waits until its fd is closed. On net and with
  my reorder it does not. If the socket was not closed, it waits on
  all three.

> It's hard to discuss this with an AI, while the locking series is still
> missing. I would still prefer to fix that first.

Then 1/2 waits for the locking series. v2 1/2 should not be applied
as posted: it leaves a matched lookup the same as on net, and it
makes the orphan pin the device. Neither form closes 2/2's two-reader
race (see 2/2) or the UAF in the walk. RFC v5 closes that race and
makes no orphan, with or without your form. On v5 with your form,
the reference also went after the lookup ended, and once the walk
takes the list lock, a clear after the unlink needs no marking (by
inspection). So after the locking series your form is the simpler
one, at the cost above (on v5 by inspection).

[1] https://lore.kernel.org/netdev/38c4aaed-3cf6-43d7-a6b8-845f809a4ec6@lin=
ux.ibm.com/

Thanks. Merry Christmas and happy holidays,
Bryam

