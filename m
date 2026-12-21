Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885633;
	b=iZ4lo2PFsXX9biLV3pJCfJdTpdqRs80rXis1OG5Aq60OBy3Sb3qgda5N9JabyNZoYOWV
	 PKi/5SRnYYedrlVlCvNwIBqhPPDIguM6czJm1rQ1Y4q5Q4XWAYa9SOJJalTmTkg9zsGcp
	 +gviMLVOA9JYvYK0RGAwGVa+lsKsSqblc9M0/vrScf9/09VHm4EsGqoGXqVXKSFTRDuiY
	 1nUPrAq/xW/h+E8LqwbtWW6ll2mqE9CLsWabNjkuHCn2LKuTb6MBAc2m2edq2pBGHKA9T
	 KEvpmwQy1n1hT+O4w8jtiJhKhqu30VAbZmVj6TqUI8fSNu76ffxZ5OUrJ9JcjRPpViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eZx9mUQlwm1wXNBvLUAwbYT6YOrfm1pdvUu+Uj74XZw=;
	b=2+osfHZS+mXgPlxShCegq4BwWpLBTwwFfJSTp6OA9BW/gsh9d8ao3o528+dJJckQSPIu
	 GIvZ7KORrozIBSb+EUWm1rnUPeyZwPwwcXBElykmAv01dgzZLJ4JtjBYnjQejvW8Lh9Rm
	 p2qppsQA7DXEVJH7AYQg6rKM6sPuhQRU6BzNGvPuSIBRjD5MnuV9g8SpzM5zjZtLmmr/n
	 GmFyHfeTYZACRIBpB/2Z78/a8USDe7Pn+LyOpgpE8EsZQ/RFPCDOtdDQqW71qBSA4iNOW
	 VFkXacKrOdPbLu4WBkWr0CibibIASzwlEYZFb3ODgSSrbzk6R8aOcuDEH7384631NYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUr9Js0V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB3B606A336
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUr9Js0V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E8E1F000DE;
	Mon, 21 Dec 2026 20:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885633;
	bh=eZx9mUQlwm1wXNBvLUAwbYT6YOrfm1pdvUu+Uj74XZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WUr9Js0V7ncOz15UNRWQamIhYQmvws2JY1WZOkFZTOS2eZokQe7zzIASYeA6c+6ZV
	 oLNdPKQoj37mUX+qhc3KLNhIOArArHdJG2jP2Ym0G7sPSjjDQYMpurmZB3CafByRvU
	 5zH78NFBz79t97ik7sLOGo7gMQMYAFlYGcr0SLNnJDDi0dFeNTu2Qw4Z05+0PAF0DR
	 DnQchKdHtzyxVP9OQJL5ZCtuhzAG3QRvL2Puyo5AHpa6chf1Xkmj7NKR7K0+0mzcCe
	 Aug0vbJNSnIIB2AV82RAM5KtmKWXMmO6QT42pCvR/9KSkBeXlet2bdvHo3dqczpD3G
	 1QSV4xR+yYDoA==
Message-ID: <sashiko-outbox-283282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/4] s390 PCI error recovery fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221175948.925-1-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:40:32 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("s390/pci: Set PCI device state to normal on hot reset"): 1
  potential issue (1 Medium)
- Patch 3 ("s390/pci: Use READ_ONCE/WRITE_ONCE for function hand..."): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 4 ("s390/pci: Report zPCI status without holding device..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221175948.925-=
1-alifm@linux.ibm.com
