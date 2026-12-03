Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336055;
	b=xUf7HmIvCD/iQ+wqpyspu041BZtW8ovg/P1N92LErP9xiSvbwmS+Rgoet1/xkg0Z+YQx
	 KLqlYN5caw3ZJcPrdBLn27/BOiI71MJYKmJFO9AWurIpFj1gwbNrZbl1y7kbgfsq9nR48
	 9oLOKZ0vW/E5wRmXNqZT0Vb4Y9mgJmxT156G5fiK+euz7CCF9v+LuljiPcQgDvvbYS97G
	 No06h383OSC24n2EnhyuVh4BtLYZuxMnoBGdnKJFxKJEcBre6P+sov5NZDNIeWHWOly2I
	 2mEqjBMtUVYHpIYQTxdd8wuGmyc9dGS1/LlDtrCF+TsOVIaup3dIsLc9F5w3qgAbjaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2eXrYovLUQb/gVkAZrQ1gwcQ+To3ncg8LVJs80tWmwE=;
	b=nm/0Ow5xu9XWmtmC5yErL6jbIweTN3L/891L2zklZ2KNIP/joL4j1VipyVFIZcCaeLB+
	 sNFzV522IoS8eHIfyjMFQjZd/xpomMvHHzmh2SwHmwYbawtmrtvt3fL9Li4jI8nV34O3N
	 aclc6Dcsf98YYLx0cUIaucygziJDLNy+uDskB5i3y2nHXPJAbhjUkQPpOyx3Fu1a+6fgy
	 H3kPSa94Rmgoc7fD+7m+2unUm8AAnlNeJUkfZAqUJP0qDDMivOAyA6zXhyqYh7BFhCpjh
	 qCSfMNk/kGR7IvK7FCVdFPWC7kTvhM5OeqJPEuhjD78glGK1R5VKfTLnJdBEbm4VJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ew9D/V5Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CF2606A322
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 22:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew9D/V5Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E805F1F000CE;
	Thu,  3 Dec 2026 22:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336055;
	bh=2eXrYovLUQb/gVkAZrQ1gwcQ+To3ncg8LVJs80tWmwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ew9D/V5QUfxLffNJ38j5t1wgbYsv0KIpNy/Or6usSlr8h/CNsOdm8fSIiqphdeZeu
	 Ajl5D64KC4IbIeXLEbV75Wso2ePMHob+454+aiyl8fd6BK6eoEZYSlbF2+nLIzDY3X
	 iLauaVbvWSB070fc7lVZDhneEml3coBacUmuvGS5nUXKx+t5v3GC7Pxwlo/+jfM8zE
	 mlSdPTa0vOUHy3yh4o3udJQv0r+iZ40qkBSXtvWRdEI8cgIpyT4lc+mQCOJeDe8oxT
	 6343JO+5aJCk1hCdRhMLYCf3iLZkiKMMfvnXa6GOT7X8Gh48G5GUqYwTPE4Ts/tBxN
	 RDTULEMESGuVg==
Message-ID: <sashiko-outbox-248734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261203214531.1395796-1-jjherne@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:14:14 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patch 5: no issues found.
- Patch 1 ("s390/vfio-ap: Prevent passing unreset queues"): 2 potential
  issues (1 High, 1 Low)
- Patch 2 ("s390/vfio-ap: bound the wait for queue reset verific..."): 3
  potential issues (2 High, 1 Low)
- Patch 3 ("s390/vfio-ap: Hold a private NIB page reference when..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("s390/vfio-ap: clear matrix_mdev link for queues not..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203214531.1395=
796-1-jjherne@linux.ibm.com
