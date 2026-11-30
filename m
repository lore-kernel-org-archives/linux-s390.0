Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023576;
	b=mhfBRSQ+QGXU9eVGJG+0DDxW4tNGr8QOQ5W5IivDoAVqlq1vQn4tkTiwHd2oq3zilQd0
	 /RacWJSR6tYpDFzTIySyDUc34ltS3/7F2ptJaH0GWGLkQ9vlZ+fdxPgBsUumcWjSH87ZQ
	 RSHtTIZ0M3sNWLAu2IDVCsAgxXu3aZ9DhVgIE+Z7CBf5z41Zh7ff4a3khi/LE7iyTJ/6P
	 CbMwqRVlHS9Vnc77NE5pg6MWMBTSy2JDEtgCEsNDX1RkUXg/1pUOCDEhImJhYGAB1wsG9
	 V5xrAUfANjskgR45Xq8dUa6h0TqNmN3Z9qTn2Ow47k0vAI3nbbh11mug37StXsl5eZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=H5Pguh15kN0w/pyAM8YsSF4q1+A7moS5yo6mU6i38kQ=;
	b=sC57DAy90DD+hfTrZ3GtqiSWQKMllEZkxG5iqvGiVsRlS0jKfFzvGQXZ0PSQRI7NZ/Ml
	 f0/dhB640D7dc+GempW8XJLhjEf6bEjUyrVaY4h+O/j1q65IB+L1INa5dbIKD8oX4OXQk
	 EH6Zt+r3ksyeh+n352KNnBWzyGz8rPJNXfN9ERXGc4PrMSMzPQHVUEMSg0mTR3Ls99Mxx
	 7iP7PgyqietffWHAHULQzoLki0yp0gXIJ0tRLtAaKtgUtXYK4dyxByhpy47YIM1xFveIu
	 Sr8S4r4sBUvN6EuMIZzQzKQ+JAMxgQ/3TaORN+g8BKCHWO8erWr2EdT/ntMUCvmBhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY7IeIgG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABEB606A32C
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 07:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY7IeIgG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C391F000C1;
	Mon, 30 Nov 2026 07:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796023576;
	bh=H5Pguh15kN0w/pyAM8YsSF4q1+A7moS5yo6mU6i38kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nY7IeIgGDKjPuu4OYuKa4I0hlon3oXlBSoTuOYoKBV6morVUKErFoYPvKBOLraDDp
	 O/he7ZOZ6YZggPkV5S/vvmUaq7X/JDD4EpT1sGCsraUpqDr0J482eeBko9Sy67Qhmk
	 SLBfw28gPMgpfKeITf5L6SKIuNPzgV35xprTNdNNKNCav+5cdZMh2+RpxhoBTlN8SA
	 7qIGnuEfpaRbP9ODvjFQZTjVGKttzOJKM9tcLgT4mkEKEGNcM70E23uMdiubjeix0V
	 qBqiqWOFJnx/cZLt2OfYS0yRx2vmQUefGTJJhOKuPwVLuSgIgWO9oZdHRgeqYgVL2i
	 YNsG28CiiCnOw==
Message-ID: <sashiko-outbox-240587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 0/2] zfcp: Use DMA streaming API to map I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "M Nikhil" <nikh1092@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261130065416.64595-1-nikh1092@linux.ibm.com>
References: <20261130065416.64595-1-nikh1092@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:26:15 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("zfcp: Use DMA streaming API to map I/O"): 5 potential issues
  (3 High, 2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130065416.6459=
5-1-nikh1092@linux.ibm.com
