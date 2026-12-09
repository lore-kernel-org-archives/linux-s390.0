Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836202;
	b=5fv3ZO1PO8ABgTjQh4M0G262WUz36l+wx8z0Ndq1ezcxAS0GuHOas9pjIMhoTrbtjY71
	 wNoAWBdjXxeZBEDuUOZMtOrHbUJsgsBm+G2HSVcv4ITcNt/TnzWUIwfq8fUGg8i+jhNIf
	 9YvDSiRWtV6nvUf/Y21A9MhmVkSCkApfKygm+yKOphLHf75hmlbupUrXlQ783vFiZSOAm
	 1r8jm4Ixn2Xb8jSDS/RDUUldzXE6QY/XSW3sH1bbI0EYq9J6x80K6FXLqYWA869NyijT2
	 VXe59f09s37UwU/kCajUBOM+3chgpHmeq9ziTyqNU0of7T1SlPmLlD/9Zx9S0rgqTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836202;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ip9RQeVTSR9loNHPwi5/PqDmhHmR/IGxdr9kMxB3J4Y=;
	b=tD70vyjVkIDhErsYA+ABazPaJKKSBV/D6mj3jilsmxPmh40iECtTnn9gxja14JBRP38J
	 dk62v/gOuTEGcP1bakwYi3DVLb7iekSBdHNfxyLfokQOseVNHctuGZeq0fOYaYxw4a116
	 NcGMISn+ZCQXc8sJzWv2SaEXYxtvV3ajNEiO6I7rEhba5bEGntg93hXcCpeM4xYU4Sb3I
	 5TvZiRZ9jIF8PHcMsHbyGP06tjDiejOpXIgsN4pNMpONi7EmFwVzHG6SD4VC0c1kbpbkn
	 BsjaBq9QQjF2AcioUvENx9Zy7RfQw1XtLT7zyBz74CetJc21fAZ0yn8kKLxixZBSmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oshzlmci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B12F606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 17:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oshzlmci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBB481F0092B;
	Wed,  9 Dec 2026 17:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836202;
	bh=ip9RQeVTSR9loNHPwi5/PqDmhHmR/IGxdr9kMxB3J4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oshzlmcinw/Wo1MmBEY6Mf2ciTbmta5HCsnPAUdb8DT5Iq3su/lx8ejZ4Qlzjm8Js
	 xriasuwNChFIh9kQ4XFNF6mTsta4TNKwmvttFh7JYYEHBPAHq91oZ4rcs1wGdNdgPu
	 7/GdsLu5IalffUrjjQTgroxGelmNd9u8uqL/Ml+Oc/CrYOk7LIK8+yA+UPJWKHQp3b
	 WA8w/7SS4PfIUNjANXlB1dzWLLVN6MXu4S9WeuewdJo+DC3wFmjBpYkuC87/UI1ieT
	 lNZzyBXxJPSyxJMimdaG5RcJ8S+HxOxKplw2qLcU0Bws7UJ9sZvhZdaqX2mzSDn/Ts
	 ZYorkYz4t07cg==
Message-ID: <sashiko-outbox-259244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] s390: Use static call trampolines unconditionally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209164114.2978771-1-hca@linux.ibm.com>
References: <20261209164114.2978771-1-hca@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 17:10:01 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("s390: Use static call trampolines unconditionally"): 5
  potential issues (1 High, 3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209164114.2978=
771-1-hca@linux.ibm.com
