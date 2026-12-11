Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020734;
	b=0QUCL7KxP6uZMD/qjWUzfYPrmcqw+/rbbUryiaQUrcT1bH9V74DC4Nkvm+8AAj1RMf5M
	 8K0L11hdZiJJA5eE/H12kxpsxaDzk1F5sSzM3RG2CrgAJ0BJexx2ZpXDOojC3wX6IpyvX
	 VqcV7L/kzgQR0Vp3WY3xOLP4Qjn8enkr2tVjQD9WR7WFn8EwpTLPE7Sg9ws1+/YWlL9Zn
	 RXurkKZQR1K0JOBUvzAjpyd1DcGijl1bFsXOBnZrfUz0wTEoWME0CmvyOMGoGQ0l5C7uL
	 QcUqYJaavUUiGRLsbLYb2pTBbiYk7pmBnGnR97TxrOb/Njgucq1ByxBbkWv++buqxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sfvLydW2cCLyJibUE0+eW62jQUXx0vJhiIsPvdbWe6Q=;
	b=Msol/s8jIPgDxEWS1Bht66HpRbc3HrrNaaG+KNf0sx0sg7mLwKcVxL4UeIfgDtCVCha1
	 wT1+vDqOxvqn+BfpP6yoDal+boTXUFm9HPA/0j3pWvL6PGCydzjMm0bYR5BfNrDaT3Xpx
	 faw1HxJ0vq6lwcXxo9GkeL2pJl5hsSqmEZagswQcaTH0n2FCEC+PldiRmIC8aL/52OPUd
	 OxXmLjh61ZQiLcloe0uCiRe/467SH2n12O+saRrkmp41na9c2JYc+DmLBv/HvF+TlGEjF
	 Pvrs81uAmKblNB9pCaxgbbWBfUXzQH9o0dTGD4mPGfQUPu8jWTgz9rvPSssjhdqhy/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I3KL/1gr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BAE606A31A
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 20:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3KL/1gr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C931F01563;
	Fri, 11 Dec 2026 20:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020734;
	bh=sfvLydW2cCLyJibUE0+eW62jQUXx0vJhiIsPvdbWe6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I3KL/1grYV8vTjz0IR+VIj7q6AcOU2hYLxXN6MrLiCxlv7Wa/SMqCi4rMOhHS2sQ8
	 UUTzfVtM2y5UYHbgoqppmjmn0Axx8RPgP3yLiMDnLKqTJciWL52mWKce88kWP2Op2V
	 cMY1wE/i6bTF6EJuZg1pMR4sk7gEzLwMCQp30GX3XWA5O97mnnieu6G1paTZQXJ4vL
	 jdKY0yoOoSRAOqgmduCkUN9k+yPAh2Az49BTD225XBCYH5A9nkbyQuTNwnDvkIEIdJ
	 UX2CpM4i/4IQAQc2THxsF98gpFsy7BTMeUBKSoyp8mNGsvNEvG7gZRUh6UuoM66ntj
	 VcJ7KsO00FnNw==
Message-ID: <sashiko-outbox-264522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211183954.526982-1-jjherne@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 20:25:29 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 2, and 5-7: no issues found.
- Patch 3 ("s390/vfio-ap: bound the wait for queue reset verific..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("s390/vfio-ap: Hold a private NIB page reference when..."): 5
  potential issues (1 High, 3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183954.5269=
82-1-jjherne@linux.ibm.com
