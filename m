Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288900;
	b=H8ceNpJu0Xt68a+tM7h4brVRx4EtWtBJSgkMCDCMOB3DRuNUNZumjmgeEbUX5RNLIi9B
	 xemn9h/96no8otbnypXiCbDwoPCeyBuUtYUa0ci6+5mLZEPmEZTo++jTqUo8uqPlDBFo7
	 pZ9+5hFGTgw5Tw5YERE/Qc1joqGneFjK4UTl0pq/oinx5CffIMXF0MJhX0jIzIcdIuwIo
	 /XI/rEEyIICHcGUno7xq1MbYVWaX5DxOn4ec84KRZZ46G4jlWJUPs+nwibwo8v6/gqjy4
	 ycMVXKdCIO76a/LxDearnjPia0bb4YgJQ8xKkZz8UtEbYIJnDWei9s8SPk10fmaAgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288900;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DRZpi2Vc3UOsa3b7lV2oxgX58ZNFmcG7GwZPDLPmc4o=;
	b=v+UPGK5Q8+WuuAafBRgz5AZRqTscUVEEVZ2ObLOx7L+lQgadhhyEp9BV/k5vL9P19Rb7
	 SuqrQxQ/59FOA7ew1aer2g2CGspEIs+xr9XQyEPM5KvJ+PSPYhcaYMnIB7LNjdszW3id9
	 JTqUU8yxWqP2O4i2M9urzeqg0c4mb4mZoNoBtwpbSWB5zzHuswE/p9XL7q6zNSUkDZkHA
	 xbRBbxkWlbIsIwiXwAuSd6q4Wy+Lm/k+Bzq9CbMbMFOU6lRMnrpDWdtmTsBuPs8PQt7A/
	 aMpXD4E/CCku8jJLuKdS9f+r51GkZE4WNgN8i8SWKxWwzOfJOJPHTTJmiBBqKQ1e3ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsBi5Hp8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48BC606A335
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 09:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsBi5Hp8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564F01F000C1;
	Thu,  3 Dec 2026 09:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288900;
	bh=DRZpi2Vc3UOsa3b7lV2oxgX58ZNFmcG7GwZPDLPmc4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DsBi5Hp86K02p0m2xgkVC/4DZCluOtUsXAJyUyGePrN6MNS5l3cHn9Sw7RXWln0PM
	 ZiY3WziJ7vrJaJ6YtB356ODCnoqqhCglcvKTg2oXJNnilYvwFGx9DHwzGSAneV/s72
	 aEEmuTgKqGvj8wK6sLfUXdaQhmLJ7qahrZp5mF47/uugaSrm1oxtPRpK0+DsMBaLZP
	 11EBeJvdhddRF+EyT+EZpBbdVE+ph9I1q8YPM71pm8A4W9dcnl08jSs7i1z21q4IU2
	 WQ+WGN4qowQ7e/3coLEbEHwiTKn3901Jjq5sg2a0MYvmMsx23XsNdwzifQfPWsM92h
	 fhgnxQ02Tp5Ig==
Message-ID: <sashiko-outbox-247423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] s390/uvdevice: Fix typos
Reply-To: sashiko-reviews@lists.linux.dev
To: "Timo Keller" <tkeller@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:08:19 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-uv-fixes-v=
1-0-3c605396591e@linux.ibm.com
