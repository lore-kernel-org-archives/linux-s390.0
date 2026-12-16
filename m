Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435314;
	b=i2FWdMgYt/BI4SMAYlqTuFr0cTD2xiM3r9ym5/xgUwTiYRD/0pBobcVcJD0P4jNUwJGn
	 xCRqmQKEmo1eQyYK6V2/p4pVytOW8aOBKyuaPNPoygKLVMYDGxh8dMRG/KwN4zREYLzD8
	 PnQJU87301n5nqaex3LG+hDADBBvG0LjydNHiBTNxZUbPDwXrneACNNSCUriFoHimjAht
	 ebu6wqEO/2FD0mhMKOyisZiyH+r8CyhXTInl17L4kUxjS77oEurbMMf4FiR8APgkcf6T/
	 xgFh+bjJrQW6KplNhzq/XHfxVNBQbx7mj8S8zb8Di3rfPg8Qaz3VnDJA//ujTJLVdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435314;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=wPZ8lLffDkMiygAPwaawWU0d32pQzSoUKtJRLqi8L1A=;
	b=EJNBdyTiwejbd3fparGw5GGD7LJ75WaehZ2960PXEPPxwrirg3TvAR+LIhC0Dfyd8JSv
	 /ETu49TV/lrRxUHAm83PQ+24BiCRaN24z0dgpf1nkKRl2wJQKuFHqE8OBCkWzeHAkI7x9
	 blh4C1CUDcNHh4lX/bPeJyFzYn7Ojna1gjDUKKLVZzXHRT3hzS6f1GPUlHleoi7Er0gPS
	 xuQDcg14HG3YPNlpxtIMqMTtYjIryXfTjPHeQxmAXcFSMY8md2ddab0/t3z0EZSxSz8hp
	 GPp753BXpsM/8F9FOZ5MruIrBsi+3dYFpuGqnCjFCZI3bvuLPlRj2Jz9uiltDpxmf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3HDWahD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C5F606A32F;
	Wed, 16 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3HDWahD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC18C1F01562;
	Wed, 16 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435313;
	bh=wPZ8lLffDkMiygAPwaawWU0d32pQzSoUKtJRLqi8L1A=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=U3HDWahDob2iS5Wv0sBBwWAfljvSgrM98k5kWPGh0LDU09RlfmtG9QhS+pGpgU9kt
	 zPaackTtFsgWTuHbFCxlNvSUy9N2uGXLjtbyzMVlqxEYSUZMv0pMM2BrpdJErdh9Ua
	 Kk5v3pk4aHl/DQrueMm6nRY4pi+VaMrXI2bIF1nclcs60JgtJn5RSxLG4LfekMyIaU
	 Lx/yOS5Syab3MNapQg5x4u9JRM0G0oDLE0fU24EItRzut0TPR73eL6niNcV9nSmR1e
	 WFAycG/Aafm6MIcx/+PV2YsOXqpjwvlRPtKu9+0t8bkJFNIt/gcOEEJLmJpmoFl2v+
	 NJa+gjFOkFD2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C323808236;
	Wed, 16 Dec 2026 15:35:13 +0000 (UTC)
Subject: Re: [GIT PULL] s390 fixes for final 7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261216140748.2807646A09-agordeev@linux.ibm.com>
References: <20261216140748.2807646A09-agordeev@linux.ibm.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261216140748.2807646A09-agordeev@linux.ibm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-5
X-PR-Tracked-Commit-Id: 1624c4127d3a9e846cd1fbf5afcfc48b90453461
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0f2b538a0e6998c94dc02dcd241df4fd668255a5
Message-Id: <179743531242.1240636.15544875066536135018.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 15:35:12 +0000
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 15:07:48 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.4-5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0f2b538a0e6998c94dc02dcd241df4fd668255a5

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
