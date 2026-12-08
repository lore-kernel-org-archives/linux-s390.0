Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727849;
	b=SDaZmGZza2XkcsjentvkS9S0WkSUsMtLs1n4FGEPxiXlNmg0t4Cz/hYbukkqcstlyQeV
	 bo0sLWIGKIXM9IycumFhavvqU7PWnhUYQLXLkTc78EM67QR6jRi0ZpNttG/Emlyeli6Ga
	 HzV0WnayEVyXlTwEq+x/O78UY+RBpC4xc6DYMwLtR8vJbaeGIcJCxZCq2tqIBgT6ffKCx
	 b+2NwkSRcyB8Qp3MSmMXJamyhHDuXLJTF3LRnKqReNceRFDrevFs+6NNuSCHwzxei42h8
	 TM5Z+o8tglUlynh3HPBn2bTh0NcmYjkMNKxg/JnulOXGaJ40TfxUEvZt0iDRVow2Upw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sBGMJMd5bsMKAAHR5ReWrs/OfaK2tf2o6GVq56LvMCs=;
	b=AFPUr/8RjNZBDTfWNnyscBJyUANvvFqX3D5KoepJd7/K/swQh7qa4f3e/DfHvJb8dDiX
	 y5ZzPzN7it5ZdW+fc/8KXhNMjg4OjqI2jAz8XaUSiqSHCTdAFINiUiu9Ur9JBwgr84tzR
	 08Psuwb/aPsyAXPbH7HxrYJwBvwb8Gi9d3VKakN5ShP42yPvdGGYoR+UDE9olzAa853g5
	 IO9Hwun6VakXOwK9Um2SF8pBbqRw1JmpdsPnzicsIcXt8XrMVU1S0b29kSX4ci+poDxH1
	 QPqPXzAiEIIJx73cn926g50fcvY8OFKQ2bhmWxmQyEdWws7Sm123JYLx9mo78iUyFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B8Vx1V/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76687606A31D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 11:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8Vx1V/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2441F00936;
	Tue,  8 Dec 2026 11:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727849;
	bh=sBGMJMd5bsMKAAHR5ReWrs/OfaK2tf2o6GVq56LvMCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B8Vx1V/MEb4eB+HSeHigkJDVIkzZna9fsFmeW1b5aM9FZvdRrBsgYq2tZJrepHG3X
	 r5G0QuZPPRNTIa0RREKeN6fnyGbxuAVkq2+8v3fxvIa4BaiPaTdIPK4WAdqscMymen
	 RqZStoJR2+3pHawxL11ETbWcuqjNJLR16r0yNylGQcAFIH2VnH5OvtGzzo2dq/9ES3
	 cmM6MOPS9TThEwADUZAngxSC2/jRaa2xYp5eK5AhF8P29alvossJzbdvmM9cdd7Bdr
	 yL+TNtOOEAigrJINVi8IZNa0YTPuOWfJCKV0FDmnLnn1s5j4qk4ESPt/W5UnA5WqYU
	 WsF5SlzuRZa5Q==
Message-ID: <sashiko-outbox-256251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] s390/vfio-ap: Fixes for queue reset and AQIC
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-1-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 11:04:08 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 5 and 6: no issues found.
- Patch 1 ("s390/vfio-ap: Prevent passing unreset queues"): 1 potential
  issue (1 Medium)
- Patch 2 ("s390/vfio-ap: Re-filter the shadow APCB when a guest..."): 1
  potential issue (1 Low)
- Patch 3 ("s390/vfio-ap: bound the wait for queue reset verific..."): 1
  potential issue (1 High)
- Patch 4 ("s390/vfio-ap: Hold a private NIB page reference when..."): 4
  potential issues (2 High, 1 Medium, 1 Low)
- Patch 7 ("s390/vfio-ap: Fix resource handling for rejected AQI..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1-4 and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com
