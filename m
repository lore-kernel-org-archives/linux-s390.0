Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668266;
	b=bKy4RjYv0WdEjC57vAIIsN7iX8h4LWAyXnZT0CNDJ1ORgWSLQJTsFrr0WhssmLRFmZRb
	 DlXPP7YObQt0R7A6wZD9VV9YcqD0DCN2I93/hTXusanPCUQiWTqy7D7K854vWhCltg5LM
	 vbCV2VuyJKBlk3NyHRuSgESTCjw4Bo4elqMiRGksOs7IN4++aNXE6ru6IhOCxGM9eKUN9
	 8+x9IJQkXbMN9/Awo+anyayRNNxl6VmJdg3araHMnWZtjS9jbRoXHWIW2/32QgfLWWlIF
	 G7JuzO/qLGCE9I0ATf8DpyUxknsUGeIKgfH5voKDgHILpGAB5o8+BOvg9dCQU0+hHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668266;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=abpXXbIECLoAzQkTswQKIlcbEUrHKRh0QromnvIF80w=;
	b=PM1wYm76VuDx6xEC9ka+Fznm93bDDDTuCxePULY9xvmSWytyV24WPouU3Zzgpku7bkl4
	 ovFOaV0fmLJvlSAMhBay6gtpgzXEVzT1+i4DXQ8RqttIRdMSs2uioJn+dOWOKmmLIKTZy
	 kxTgPRseUC985k9CzsmSZWJvFDaprIoIM6k/TTWspM0jjRKeRMt3QM6lA9DAt3vcmpatT
	 /J9+7P4l92f0nXswvVFTmGGKkaoP6D7Pos1lQB9qUhOqZPmMxFAFijcfzhAlEQY/EG5Ph
	 25ucklhiaup5dQwVnxE1fG+uQp3osx27nxUelPp7NHwILlEHRF/CF48IYhmJY8eiLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Yg2PM3dj;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF6D606A334
	for <linux-s390@vger.kernel.org>; Sat, 19 Dec 2026 08:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF6D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Yg2PM3dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797668260; x=1797927460;
	bh=abpXXbIECLoAzQkTswQKIlcbEUrHKRh0QromnvIF80w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Yg2PM3dj9vn7TVTzdufenueqoaGY7lS8G22ehOE187F6U26e6imqKZJHarZ89oJSq
	 xEpjemKDfS9Fyj8j/aXHPHmasUhgVHsmHbtYXnrLTlGXRTApMQCG6WLPexY7ufERK9
	 XL+O4l2ggzcfeVedv1XRNzBIPOT7NMamwxIppIlT/eMK8N7tgp9+dlYgcA6us2ab3Q
	 XW3vXs3obohgN8ymBB+ZWTDLS3D1S2CYZxaX8Stgv3bGB1YjvGFGkn9cukykKdiCUH
	 5mg9TPl6h3tHyHzTi8dsQsULMjJ1WbGE0ys76803M6UCmAqB9vfBx7Q/FKoaTLk1kK
	 ZkXKDJ2a9wvig==
Date: Sat, 19 Dec 2026 08:17:34 +0000
To: netdev-bot+sashiko@kernel.org
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Alexandra Winter <wintera@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-s390@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2 1/2] net/iucv: clear hs_dev before dropping its reference
Message-ID: <20261219081729.3814305-1-hexlabsecurity@proton.me>
In-Reply-To: <179359485426.3131.5871050350296378168@kernel.org>
References: <20261028-b4-disp-dd3e4ebb-v2-1-3747658d59bd@proton.me> <179359485426.3131.5871050350296378168@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: a5bdcf9cbef2fbb311273ce1f1ad0d89c592f16d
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

On Mon, 02 Nov 2026 04:47:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] The clear-before-put reorder in __iucv_sock_close() does not
>   give the guarantee its new comments describe.
[...]
> If the guarantee is wanted, would it work to do the clear under
> write_lock_bh(&iucv_sk_list.lock), the way iucv_sock_bind() stores
> hs_dev, and call dev_put() after the unlock? Otherwise, could the comment=
s
> say that the change only annotates the race for KCSAN?

Agreed. Measured on QEMU TCG with an emulated HiperSockets adapter,
not on hardware, with test-only delays that hold one side: with a
lookup held after it matched the socket, the reorder drops the
reference while the lookup still runs, as net does. Alexandra
suggested the clear in iucv_sock_kill() after iucv_sock_unlink(),
which takes your write lock. With that form (dev_put() moved with the
clear), the reference goes after the lookup ends. v2 1/2 should not be
applied as posted, and it waits for the locking series. Details in my
reply to Alexandra on this patch.

> - [Medium] afiucv_hs_callback_syn() now always takes a device reference
>   from skb->dev (line 1936) instead of copying the listener's hs_dev.
[...]
> Would it help to refuse the SYN when the listener's hs_dev has already
> been cleared?

The delta is real. On net, an orphan that copies the cleared hs_dev
holds no device, and an unregister finished in about 60 ms. With 1/2
it held the device, and an unregister had not finished after 25 s.
Alexandra's form pins the device the same way, since close() no
longer clears the listener's hs_dev. Refusing the SYN there goes
through the refusal path, which leaks the child (your third point; by
inspection). With the locking series [1] the same run makes no orphan,
with or without Alexandra's form.

The pre-existing ones are real and still on net:
- the child leaked on the refusal paths: Hidayath has a fix waiting
  for the locking series;
- afiucv_netdev_event(): when a read over the window closes the socket
  during the walk, the FIN finds hs_dev NULL (-ECONNRESET, no fault
  here). A release during the walk is a UAF, on net and with both
  forms: "slab-use-after-free in iucv_send_ctrl" from
  afiucv_netdev_event(). Nagamani's patch [2] takes the list lock and
  a socket reference there (by inspection); it is on hold for the
  locking series;
- the raw dev_queue_xmit() result: by inspection; not touched here.

[1] https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-0-0bce531e2=
0d0@proton.me/
[2] https://lore.kernel.org/netdev/20260917071706.23831-1-nagamani@linux.ib=
m.com/

Thanks,
Bryam

