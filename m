Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466644;
	b=XObKDZOvNVLWTOS4L3zCh/UusC93lgka51mQqQmDPInZ606+aCh6b95a9toP++6DOfFc
	 fETfXQ599oGn04SVUGKOc0WQG2mirIy7pQ1VZnGqyqfehophCmQsiFMPtt1p/XiImUpw3
	 QK/zBxB2JNqfL1BSKDQzMb2rNZw48iEkcP8ON3R2pep51w1Ocpcy+xHaj6xVx2FMvfplx
	 YOgJECT3Yl1o5t+/vQ9eKjal8AQR7Lt8/z1C1fD9HRao4krLoyOG8GSOaXYWogXkmiVSA
	 5/fwsTydy+G4ZPIHM2OZIH8MB+AaL9D4d/cyOFIUac4aDFcBAWgMCMp561wzRnIMk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466644;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wwQS9o3y+e97HmyQur7gqsBspXrkwNZelJZEbQqrsGA=;
	b=gi1SjgypKhcVj3XwRStKwK1j3sksAWtyupFLW+iMkKsi5gUoCZBQONhzC83pTP3dP9xU
	 ix/p/5YPT97qtVXT4Nsxr6poMCMwa7xdSqCK/cx1Xi2+Wu1t8Yl7CXIJOFnNNo/fcRU0W
	 p3L43HNRbJFyHu8xqWpCcKCsPO7xfY/bSjb3gIkj46I+i6QEgJURLXCIcEBuR1hoNwTwv
	 6ZinZKNh5uwXLXo25dfjMDVIWdvndk7/d8ErlneM9+gGxDTFRKVte+9wg3Ww3yvZNlYOr
	 vTBg4wYNEGUcl+wrRrnLvP5EuRX1Y6OO7HsKGYwEZXTAG8yQRLMRLYqdUyqTPW9bdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=C4PEBqeR;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30D20606A31F;
	Mon, 28 Dec 2026 14:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=C4PEBqeR
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 46B03C92FC; Mon, 28 Dec 2026 23:04:01 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798466641;
	bh=Qn3IbzC1hXu4JR3WAl7nyERg0qbOdICNS01rrL4Ie7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=C4PEBqeRRn5UAW5Rzhvq7+PRP2UnbwHkWVIBzxt3fno35Tq/We1MY+EdS8WJs5j2z
	 kmxUTDiB8haxtkyJAyHwFBxBqCI4hIuz3LVAvJDcNY9GVoitOWUPi4NmC+xxm9IXhn
	 8CVL8bct9fw/avFGsrFUBywphGfL20iUs0CFj6d3klO/JIyLtlaXQbOBM/QDB5Okld
	 tCK2Dzc+fHkHWmnTsoUozsce2MEfZqUPRjXV2FVY6R+1lj0oSwL49GF3O8FUR7yPrP
	 VOYMVPWt2irKTzcVC2faevyaSw38nw49nutBCTA607kOruSbEHNk3c1hkZjTrJiUQP
	 ILxx5a+muWKkw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] md: check for a reshape before a resync
Date: Mon, 28 Dec 2026 22:34:19 +0900
Message-ID: <20261228-md-reshape-check-reply@snowrabbit.org>
In-Reply-To: <20261228041134.2734962-1-mc@raidlab.org>
References: <20261228041134.2734962-1-mc@raidlab.org>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Miroslav,

> If the machine crashes during a reshape while the array is written,
> both resync_offset and reshape_position are set at the next start. md
> continues the reshape, but md_get_active_sync_action() checks
> resync_offset first and returns ACTION_RESYNC.

Thank you for this.  I had seen the BUG_ON() and put it down to
something else, so your explanation helped me a lot.

I logged the writes to the members during a reshape with writes to the
array running, and rebuilt the disks as a power cut in the middle would
leave them.  Then I assembled the array, let the reshape finish, and
assembled it once more.

Without the patch, a RAID5 going from 64K to 128K chunks kept the old
chunk size in its superblock in all nine cuts, and after the second
assembly about 80% of the array read back wrong.  When a device was
added to RAID5 or RAID6, the new size only showed up after the second
assembly.  A RAID10 going from 64K to 128K chunks hit the BUG_ON() in
reshape_request() in all three cuts I tried.

With the patch the chunk size and the array size were right as soon as
the reshape had finished, and the BUG_ON() did not come in nine cuts.

This was master at a79543c10b20 in x86_64 VMs, with some other raid5
fixes applied and a delay added at the end of the reshape.  I did not
try the wrong parity after a disk failure.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>

Some writes that complete right at the end of a reshape can still be
lost in such a cut.  That is a different problem, and I am working on
patches for it.

Thanks,
Showta
