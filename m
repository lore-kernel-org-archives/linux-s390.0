Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650679;
	b=wqh5WeRxS1O/qRArHH6ufSxpbAt2zewpnz+9n+L71s6wzMmbn4VOl00u5y4lgcC4YDYS
	 hr435u4SBMG/X2SSH/zpPebOB0v3xD+r2xbyNYUEnkAtltRV6fTUIW+SggWwTAl1Oz+Xb
	 NkQmpAoEbnMIgyV74hs9Y5hJTrSQQRIQjJoeVD876tHSnZWP5FHdqeVaHKtNQzTdNJMpG
	 JaW3J8bdE57jwn8KnhcWBUFNr8Zn6BH/aD71RlbjYg88LXLAiMEpiKn8vqrikgo/e5poo
	 b34Yb/Uvo9w0tu8xBhPfPzQr6/H43D8iHVwFRNuH8UrT/BMryuEILBMVoxSMi52UqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QYFn/kM9Cd3C0TK+3aElDUgfK8bl7vX/kBGmerrJBKw=;
	b=vqUTMKVJj8Bpb9ftQtrGZV4LHfw/YstLPSkyH4jpcRgMGMhXgMKgKo7J6nE/Iszxg6xb
	 cS6iC4TyN16wY3KfyCaja568r5YhBZZFuYHkzmtWxU+JTCbe4d4Fa3bHMU9xu7DxUZ4kj
	 P49++OWzj2282LzhPAw4iwaqn52+D0/sJiOIj/03TZDPeXTqwV5TrnDJS9dJcLFFv+BHU
	 4Qc0CvX4vcuOg9CWs/d3arX2lmENYoS4fwlzKW8+9IX8pM0iGACtxXWHLW61YqsZEuDmm
	 1pJ0ZuSXh9k1riuHJIGk1AeqmfqO44XEKCWBWgEH+AWmCKLGazy9k8EndIB9dajxG1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLsdmZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC271606A321
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 13:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLsdmZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3121F0093B;
	Mon,  7 Dec 2026 13:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650679;
	bh=QYFn/kM9Cd3C0TK+3aElDUgfK8bl7vX/kBGmerrJBKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZLsdmZ261vo+zS4UbAPTv017GPnCdGqJAxhM6iArslpF8iiiHA0pFlnL/LCRlqVv
	 5BDy6m9QQgl5uxwdksYBuXfv6L1ZvksMuP7yFIB7/o+15it6o/xh2ar20OspKhRoYc
	 WM7/r7ZPYxuMzY4x7xTLPdYQzDWhqZ4BPaxeSTXOg5YGB7OCFiP8rGnxiZr88CzoMC
	 6wOwExtMYgSneRjqhgklEaudOhgDBoEl0F3rWZLeLxYsDaVo75hf28TE14fIvCTQ5y
	 nPUiNQ+OFRmk97fkmPH9e8HqY7JedulHb5S0hZ3mLGSnXL9jW88SoI4oAU9JXNl++c
	 RKle47bGXi43Q==
Message-ID: <sashiko-outbox-254149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] KVM: s390: Even more fixes for 7.4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207115911.155224-1-imbrenda@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:37:59 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("KVM: s390: Only allocate page table when cmma is ena..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115911.1552=
24-1-imbrenda@linux.ibm.com
